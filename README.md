Battlezone disassembly
======================

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of
[Battlezone](https://en.wikipedia.org/wiki/Battlezone_(1980_video_game)),
created using [SkoolKit](https://skoolkit.ca).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [Battlezone disassembly](https://pobtastic.github.io/battlezone/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/battlezone/))
* [Battlezone disassembly](https://pobtastic.github.io/battlezone/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/battlezone/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/bz.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/bz.skool > bz.asm

Credits
-------

Some of the names and explanations, and all of the drawings, come from the
author's own [design notes](https://github.com/pobtastic/zx-battlezone), which
are used with permission.

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1984 [Quicksilva Ltd](https://en.wikipedia.org/wiki/Quicksilva)
