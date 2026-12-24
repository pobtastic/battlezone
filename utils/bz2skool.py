#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
import difflib
import re
import textwrap
from collections import OrderedDict

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

BATTLEZONE_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(BATTLEZONE_HOME)
BATTLEZONE_Z80 = '{}/Battlezone.z80'.format(BATTLEZONE_HOME)
BATTLEZONE_CTL = '{}/bz.ctl'.format(BUILD_DIR)

RADAR = 0x6300
# The first address after the line lists.
LINES_END = 0xD98A

# The arguments of the #MODEL macro which are the same for every view:
# forwards, sideways, heights, number of points, screen columns.
TANK = (0xD98A, 0xDA7E, 0xDB72, 0x10, 0xDEB0)
SUPER_TANK = (0xD9AA, 0xDA9E, 0xDB92, 0x0C, 0xDEA8)
MISSILE = (0xD9C2, 0xDAB6, 0xDBAA, 0x07, 0xDE9E)
SHELL = (0xD9D0, 0xDAC4, 0xDBB8, 0x04, 0xDE98)
OBSTACLE = (0xD9D8, 0xDACC, 0xDBC0, 0x07, 0xDE9E)
SHELL_BURST = (0xDA6A, 0xDB5E, 0xDC52, 0x0A, 0xDEA4)

# The routines which make the corners of the low block into the other obstacles.
MAKE_PYRAMID = 0xA503
MAKE_CUBE = 0xA526


def model(points, direction, distance, name, fix=None):
    def macro(addr):
        args = [f'${arg:04X}' if arg > 0xFF else f'${arg:02X}' for arg in points]
        args += [f'${addr:04X}', f'${direction:02X}', f'${distance:04X}']
        if fix:
            args.append(f'${fix:04X}')
        return ['#UDGTABLE', f'{{ #MODEL{",".join(args)}({name}) }}', 'UDGTABLE#']
    return macro


def explode(start, name):
    return lambda addr: ['#UDGTABLE', f'{{ #EXPLODE${start:04X}({name}) }}', 'UDGTABLE#']


def saucer(addr):
    return [
        '#UDGTABLE(default,centre,centre,centre,centre)',
        '{ #SAUCER$00(saucer-1)',
        '| #SAUCER$01(saucer-2)',
        '| #SAUCER$02(saucer-3)',
        '| #SAUCER$03(saucer-4) }',
        'UDGTABLE#'
    ]


def obstacle(name, fix=None):
    return (
        (0x00, 'The first side.', model(OBSTACLE, 0x40, 0x1000, f'{name}-1', fix)),
        (0x3C, 'The second side.', model(OBSTACLE, 0x00, 0x1000, f'{name}-2', fix)),
        (0x78, 'Both sides.', model(OBSTACLE, 0x20, 0x1000, f'{name}-3', fix))
    )


def view(picture):
    return ((0x00, None, picture),)


OBSTACLE_DESC = (
    'Three lists of lines, which are #N$3C bytes apart: one for each side on '
    'its own, and one for when both can be seen.'
)

# Address, title, label, description, and then the offset, introduction and
# picture for each list of lines in the block.
MODELS = (
    (0xD000, 'Tank Lines (Right)', 'Tank_Lines_Right',
     'The lines for a tank which is facing directly to the right.',
     view(model(TANK, 0xE8, 0x1200, 'tank-right'))),
    (0xD052, 'Tank Lines (Front Right)', 'Tank_Lines_FrontRight',
     'The lines for a tank which is facing partly towards the player, and partly to the right.',
     view(model(TANK, 0x20, 0x1200, 'tank-front-right'))),
    (0xD0DC, 'Tank Lines (Front)', 'Tank_Lines_Front',
     'The lines for a tank which is facing the player.',
     view(model(TANK, 0x40, 0x1200, 'tank-front'))),
    (0xD136, 'Tank Lines (Front Left)', 'Tank_Lines_FrontLeft',
     'The lines for a tank which is facing partly towards the player, and partly to the left.',
     view(model(TANK, 0x5C, 0x1200, 'tank-front-left'))),
    (0xD1C0, 'Tank Lines (Left)', 'Tank_Lines_Left',
     'The lines for a tank which is facing directly to the left.',
     view(model(TANK, 0x9C, 0x1200, 'tank-left'))),
    (0xD212, 'Super Tank Lines (Right)', 'SuperTank_Lines_Right',
     'The lines for a super tank which is facing to the right.',
     view(model(SUPER_TANK, 0x10, 0x1900, 'super-tank-right'))),
    (0xD274, 'Super Tank Lines (Front)', 'SuperTank_Lines_Front',
     'The lines for a super tank which is facing the player.',
     view(model(SUPER_TANK, 0x40, 0x1900, 'super-tank-front'))),
    (0xD2D6, 'Super Tank Lines (Left)', 'SuperTank_Lines_Left',
     'The lines for a super tank which is facing to the left.',
     view(model(SUPER_TANK, 0x70, 0x1900, 'super-tank-left'))),
    (0xD338, 'Saucer Lines', 'Saucer_Lines',
     'The lines for the saucer. This looks the same from every side, so it only needs one list.',
     view(saucer)),
    (0xD392, 'Missile Lines (Right)', 'Missile_Lines_Right',
     'The lines for a missile which is facing to the right.',
     view(model(MISSILE, 0x10, 0x1800, 'missile-right'))),
    (0xD3DC, 'Missile Lines (Front)', 'Missile_Lines_Front',
     'The lines for a missile which is facing the player.',
     view(model(MISSILE, 0x40, 0x1800, 'missile-front'))),
    (0xD43E, 'Missile Lines (Left)', 'Missile_Lines_Left',
     'The lines for a missile which is facing to the left.',
     view(model(MISSILE, 0x70, 0x1800, 'missile-left'))),
    (0xD488, 'Shell Lines', 'Shell_Lines',
     'The lines for a shell, for both the player and the enemy.',
     view(model(SHELL, 0x20, 0x0600, 'shell'))),
    (0xD4A2, 'Cube Lines', 'Cube_Lines', OBSTACLE_DESC, obstacle('cube', MAKE_CUBE)),
    (0xD554, 'Pyramid Lines', 'Pyramid_Lines', OBSTACLE_DESC, obstacle('pyramid', MAKE_PYRAMID)),
    (0xD5F6, 'Low Block Lines', 'LowBlock_Lines', OBSTACLE_DESC, obstacle('low-block')),
    (0xD6B8, 'Tank Wreckage Lines', 'TankWreckage_Lines',
     "The lines for the four pieces of a tank, or of a super tank, after it's been hit.",
     view(explode(0xA9D2, 'tank-wreckage'))),
    (0xD7CC, 'Saucer Wreckage Lines', 'SaucerWreckage_Lines',
     "The lines for the four pieces of the saucer after it's been hit.",
     view(explode(0xA94D, 'saucer-wreckage'))),
    (0xD8B0, 'Missile Wreckage Lines', 'MissileWreckage_Lines',
     "The lines for the four pieces of a missile after it's been hit.",
     view(explode(0xAA24, 'missile-wreckage'))),
    (0xD95C, 'Shell Burst Lines', 'ShellBurst_Lines',
     'The lines for a shell which has just burst.',
     view(model(SHELL_BURST, 0x20, 0x0A00, 'shell-burst')))
)


def wrap(line):
    return textwrap.wrap(
        line, 80, subsequent_indent='. ', break_long_words=False, break_on_hyphens=False
    )


def length(size):
    return f'${size:02X}' if size < 0x100 else f'${size:04X}'


class Battlezone:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def get_radar(self):
        frames = []
        addr = RADAR
        while self.snapshot[addr] or self.snapshot[addr + 0x01]:
            # Each byte to draw is stored as its screen address, and then a word
            # with the pixels in it.
            size = self.snapshot[addr + 0x01] * 0x04
            frames.append((addr, size))
            addr += 0x02 + size
        lines = [
            f'b ${RADAR:04X} Graphics: Radar Sweep',
            f'@ ${RADAR:04X} org=${RADAR:04X}',
            f'@ ${RADAR:04X} label=Graphics_RadarSweep'
        ]
        lines += wrap(
            f"D ${RADAR:04X} The #N${len(frames):02X} frames of the radar's sweeping line, as used "
            'by #R$90BA. Each frame starts with the angle of the sweep and the number of bytes to '
            'draw, followed by the screen address and the pixels for each of those bytes. The '
            'frames end with a zero word.'
        )
        lines.append(f'E ${RADAR:04X} #UDGTABLE {{ #ANIMATE$05,${len(frames):02X}(radar) }} UDGTABLE#')
        for number, (start, size) in enumerate(frames, 1):
            lines.append(f'N ${start:04X} Frame #N${number:02X}.')
            lines.append(f'  ${start:04X},$01 Angle.')
            lines.append(f'  ${start + 0x01:04X},$01 Number of bytes to draw.')
            lines.append(f'  ${start + 0x02:04X},{length(size)},$04 #RADAR${start:04X}(radar-{number})')
        lines.append(f'W ${addr:04X},$02 Terminator.')
        return '\n'.join(lines) + '\n'

    def get_lines(self):
        lines = []
        starts = [addr + part[0] for addr, *_, parts in MODELS for part in parts]
        ends = dict(zip(starts, starts[1:] + [LINES_END]))
        for addr, title, label, description, parts in MODELS:
            lines.append(f'b ${addr:04X} Model: {title}')
            lines.append(f'@ ${addr:04X} label=Model_{label}')
            lines += wrap(f'D ${addr:04X} {description}')
            for offset, introduction, picture in parts:
                start = addr + offset
                if introduction:
                    lines.append(f'N ${start:04X} {introduction}')
                table = picture(start)
                lines.append(f'N ${start:04X} {table[0]}')
                lines += [f'. {row}' for row in table[1:]]
                self.add_line_list(lines, start, ends[start])
            lines.append('')
        return '\n'.join(lines)

    def add_line_list(self, lines, start, end):
        # Each line is four words long.
        size = self.snapshot[start] * 0x08
        unused = start + 0x01 + size
        lines.append(f'  ${start:04X},$01 Number of lines.')
        lines.append(f'W ${start + 0x01:04X},{length(size)},$08')
        if unused < end:
            lines.append(f'  ${unused:04X},{length(end - unused)} Unused.')

    def check(self):
        with open(BATTLEZONE_CTL) as f:
            ctl = get_blocks(f.read())
        differences = 0
        for name, snippet in (('radar', self.get_radar()), ('lines', self.get_lines())):
            blocks = get_blocks(snippet)
            changed = 0
            for addr, block in blocks.items():
                diff = list(difflib.unified_diff(
                    ctl.get(addr, []), block, f'bz.ctl ${addr}', f'{name} ${addr}', n=0, lineterm=''
                ))
                if diff:
                    changed += 1
                    print('\n'.join(diff))
            print(f'{name}: {len(blocks) - changed} of {len(blocks)} blocks match')
            differences += changed
        return 1 if differences else 0


def get_blocks(text):
    blocks = OrderedDict()
    for block in re.split(r'\n\s*\n', text):
        lines = block.strip('\n').split('\n')
        match = re.match(r'[bcgistuw] \$([0-9A-F]{4})', lines[0])
        if match:
            blocks[match.group(1)] = lines
    return blocks


def run(subcommand):
    if not os.path.isfile(BATTLEZONE_Z80):
        tap2sna.main(('-d', BATTLEZONE_HOME, '@{}/battlezone.t2s'.format(BATTLEZONE_HOME)))
    battlezone = Battlezone(get_snapshot(BATTLEZONE_Z80))
    if subcommand == 'check':
        sys.exit(battlezone.check())
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    with open(ctlfile, 'wt') as f:
        f.write(getattr(battlezone, methods[subcommand][0])())


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('radar', ('get_radar', 'Radar Sweep (25344-26873)')),
    ('lines', ('get_lines', 'Model Lines (53248-55689)')),
    ('check', ('check', 'Compare all of the above with bz.ctl (writes nothing)')),
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce or check ctl file snippets for \"Battlezone\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
