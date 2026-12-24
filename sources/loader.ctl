; Copyright Quicksilva Ltd 1984, Atari, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $5CCB @start
> $5CCB @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $5CCB @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $5CCB @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $5CCB @remote=main:$B77A
b $5CCB BASIC Loader
@ $5CCB org=$5CCB
@ $5CCB label=BASIC_Loader
D $5CCB The first program on the tape. It starts by itself from line 10, loads
. the machine code from the next file, and then runs it.
. #TABLE(default,centre,centre)
. { =h Line | =h BASIC }
. { 0 | The copyright message }
. { 10 | POKE 23693,0: POKE 23624,0: OUT 254,0: CLEAR 25343 }
. { 20 | LOAD ""CODE }
. { 30 | POKE 23693,71: POKE 23624,71: CLS }
. { 40 | PRINT USR 65280 }
. TABLE#
N $5CCB Line 0 is never run. It's only there to be seen by anyone who lists the
. program.
  $5CCB,$02 Line number (0).
W $5CCD,$02 Line length.
N $5CCF This moves the text to the top left of the screen, so that it's printed
. over the line number.
  $5CCF,$03 AT 0,0.
T $5CD2,$02A0,$20
T $5F72,$01
  $5F73,$01 End of the line.
N $5F74 Line 10 sets everything to black on black, so nothing can be seen while
. the next file loads. This hides its name, which is "HELLO?". It also keeps
. BASIC below #R$6300@main(Graphics_RadarSweep), where the game goes.
  $5F74,$02 Line number (10).
W $5F76,$02 Line length.
  $5F78,$15 Write #COLOUR$00 to *#SKOOLKID$5C8D(ATTR_P).
  $5F8D,$15 Write #COLOUR$00 to *#SKOOLKID$5C48(BORDCR).
  $5FA2,$13 Set the border to #INK$00.
  $5FB5,$0C Set the top of BASIC's memory to #N($62FF), and clear the screen.
  $5FC1,$01 End of the line.
N $5FC2 Line 20 loads #N$0300 bytes to #N($FD00), which is the rest of the
. loader.
  $5FC2,$02 Line number (20).
W $5FC4,$02 Line length.
  $5FC6,$04 Load the next file.
  $5FCA,$01 End of the line.
N $5FCB Line 30 gets the colours ready for the game.
  $5FCB,$02 Line number (30).
W $5FCD,$02 Line length.
  $5FCF,$16 Write #COLOUR$47 to *#SKOOLKID$5C8D(ATTR_P).
  $5FE5,$16 Write #COLOUR$47 to *#SKOOLKID$5C48(BORDCR).
  $5FFB,$01 Clear the screen.
  $5FFC,$01 End of the line.
N $5FFD Line 40 never prints anything, as the machine code doesn't return.
  $5FFD,$02 Line number (40).
W $5FFF,$02 Line length.
  $6001,$0D Run #R$FF00.
  $600E,$01 End of the line.

i $600F

u $FD3F Unused Finish Loading
@ $FD3F label=Unused_FinishLoading
D $FD3F An altered copy of #SKOOLKID$053F(SA/LD-RET) from the ROM, which no
. longer tests for BREAK. It isn't used, as #R$FD56 still finishes with the
. ROM's own version.
C $FD3F,$01 Stash the result on the stack.
M $FD40,$0A Set the border back to the colour held by
. *#SKOOLKID$5C48(BORDCR).
C $FD40,$03
C $FD43,$02,b$01 Keep only bits 3-5.
C $FD45,$03
C $FD48,$02
C $FD4A,$04 Read from the keyboard, as if to test for BREAK.
C $FD4E,$01 Move the result for the BREAK key into the carry flag.
C $FD4F,$01 Enable interrupts.
N $FD50 The ROM only jumps here if BREAK isn't being pressed, but this always
. does.
C $FD50,$02 Jump to #R$FD54.
N $FD52 This is where the ROM reports that BREAK was pressed.
C $FD52,$02
N $FD54 Finish without stopping.
@ $FD54 label=Unused_FinishLoading_Return
C $FD54,$01 Restore the result from the stack.
C $FD55,$01 Return.

c $FD56 Load Block
@ $FD56 label=Load_Block
D $FD56 Loads one block from the tape. This is a copy of
. #SKOOLKID$0556(LD-BYTES) from the ROM, with three changes:
. #LIST
. { The border is set to #INK$00 at the start, rather than to #INK$07. }
. { The border doesn't change while loading, so there aren't any stripes. }
. { BREAK isn't tested while loading. }
. LIST#
R $FD56 IX Where to load the block
R $FD56 DE The length of the block
R $FD56 A The expected flag byte
R $FD56 F Carry flag set to load the block, or reset to verify it
R $FD56 O:F Carry flag set if the block loaded correctly
N $FD56 The shadow zero flag stays reset until the flag byte has been checked.
  $FD56,$03 Reset the zero flag, and keep it with the flag byte in #REGaf'.
  $FD59,$01 Disable interrupts.
  $FD5A,$04 Set the border to #INK$00.
N $FD5E Every way out of this routine goes through the ROM, which puts the
. border back, turns interrupts on again, and stops with an error if BREAK is
. being pressed. This means that BREAK only works as a block finishes.
  $FD5E,$04 Stash #SKOOLKID$053F(SA/LD-RET) on the stack, as the return
. address.
  $FD62,$03 Read the tape input, and move it to bit 5.
  $FD65,$02,b$01 Keep only bit 5.
  $FD67,$02,b$01 Set bit 1, which would be a border of #INK$02 in the ROM.
  $FD69,$01 Store the tape level and the border colour in #REGc.
  $FD6A,$01 Set the zero flag.
N $FD6B Start looking for the leader tone again. The ROM returns from here if
. BREAK is pressed, but the zero flag is always set in this version.
@ $FD6B label=Load_Block_Restart
  $FD6B,$01 Return if the zero flag isn't set.
N $FD6C Look for any signal on the tape.
@ $FD6C label=Load_Block_FindSignal
  $FD6C,$05 Call #R$FDE7 and jump to #R$FD6B if no edge was found.
N $FD71 Wait for about a second, to let the signal settle.
  $FD71,$03 Set the delay counter to #N$0415.
@ $FD74 label=Load_Block_Wait
  $FD74,$02 Loop until #REGb is zero.
  $FD76,$05 Decrease the delay counter by one, and jump to #R$FD74 until it's
. zero.
  $FD7B,$05 Call #R$FDE3 and jump to #R$FD6B if two edges weren't found.
N $FD80 Count #N($0100,$04,$04) pairs of edges which are far enough apart to be
. the leader tone.
@ $FD80 label=Load_Block_Leader
  $FD80,$02 Set the timing constant to #N$9C.
  $FD82,$05 Call #R$FDE3 and jump to #R$FD6B if two edges weren't found.
  $FD87,$05 Jump to #R$FD6C if the edges were too close together.
  $FD8C,$03 Jump to #R$FD80 until all of the pairs have been counted.
N $FD8F The leader tone is followed by two shorter pulses.
@ $FD8F label=Load_Block_Sync
  $FD8F,$02 Set the timing constant to #N$C9.
  $FD91,$05 Call #R$FDE7 and jump to #R$FD6B if no edge was found.
  $FD96,$05 Jump to #R$FD8F if this was still part of the leader tone.
  $FD9B,$04 Call #R$FDE7 to find the end of the second short pulse, and return
. if it wasn't found.
N $FD9F The ROM changes the colours of the border here, ready for the data.
  $FD9F,$01 Fetch the tape level and the border colour.
  $FDA0,$02,b$01 Flip bits 0-1.
  $FDA2,$01 Write them back to #REGc.
  $FDA3,$02 Start with a parity of #N$00.
  $FDA5,$02 Set the timing constant for the first bit to #N$B0.
  $FDA7,$02 Jump to #R$FDC8.
N $FDA9 A byte has been loaded, so work out what to do with it.
@ $FDA9 label=Load_Block_Byte
  $FDA9,$03 Jump to #R$FDB3 if the flag byte hasn't been checked yet.
  $FDAC,$02 Jump to #R$FDBD if this is verifying rather than loading.
  $FDAE,$03 Write the byte to memory.
  $FDB1,$02 Jump to #R$FDC2.
N $FDB3 The first byte is the flag byte, which isn't stored.
@ $FDB3 label=Load_Block_CheckFlag
  $FDB3,$02 Keep the carry flag in bit 0 of #REGc.
  $FDB5,$02 Return if this isn't the expected flag byte.
  $FDB7,$03 Restore #REGc and the carry flag.
  $FDBA,$01 Add one to the length, as the flag byte isn't part of it.
  $FDBB,$02 Jump to #R$FDC4.
N $FDBD Compare the byte with the one in memory. The game never uses this.
@ $FDBD label=Load_Block_Verify
  $FDBD,$05 Return if the byte is different from the one in memory.
N $FDC2 Move on to the next byte.
@ $FDC2 label=Load_Block_NextAddress
  $FDC2,$02 Move to the next address.
@ $FDC4 label=Load_Block_NextByte
  $FDC4,$01 Decrease the length by one.
  $FDC5,$01 Switch to the shadow #REGaf register.
  $FDC6,$02 Set the timing constant for the first bit to #N$B2.
N $FDC8 Load the eight bits of a byte, starting with the highest.
@ $FDC8 label=Load_Block_StartByte
  $FDC8,$02 Set a marker bit, which drops out once there are eight bits.
@ $FDCA label=Load_Block_Bit
  $FDCA,$04 Call #R$FDE3 and return if two edges weren't found.
  $FDCE,$03 Compare the time taken with #N($CB). A longer time is a one.
  $FDD1,$02 Rotate the new bit into the byte.
  $FDD3,$02 Set the timing constant for the next bit to #N$B0.
  $FDD5,$03 Jump to #R$FDCA until the marker bit drops out.
N $FDD8 The last byte of the block makes the parity zero if it's all correct.
  $FDD8,$03 Merge the byte into the parity.
  $FDDB,$04 Jump to #R$FDA9 until the length is zero.
  $FDDF,$03 Set the carry flag if the parity is zero.
  $FDE2,$01 Return.

c $FDE3 Find Tape Edges
@ $FDE3 label=Find_TapeEdges
D $FDE3 Waits for two edges on the tape, which are where the signal changes
. level. This is a copy of #SKOOLKID$05E3(LD-EDGE-2) from the ROM.
R $FDE3 B Timing constant
R $FDE3 C Tape level (bit 5) and border colour (bits 0-2)
R $FDE3 O:B Time taken, counting up from the timing constant
R $FDE3 O:F Carry flag set if the edges were found, or reset if time ran out
  $FDE3,$04 Call #R$FDE7 for the first edge, and return if it wasn't found.
N $FDE7 Wait for one edge.
@ $FDE7 label=Find_TapeEdge
  $FDE7,$02 Set the delay counter to #N$16.
@ $FDE9 label=Find_TapeEdge_Delay
  $FDE9,$03 Decrease the delay counter by one, and loop until it's zero.
  $FDEC,$01 Reset the carry flag.
N $FDED Read the tape until its level changes.
@ $FDED label=Find_TapeEdge_Sample
  $FDED,$02 Add one to the time taken, and return if time has run out.
  $FDEF,$06 Read the tape input, and move it to bit 5. The ROM tests for BREAK
. here too.
  $FDF5,$01 Compare it with the last level.
  $FDF6,$02,b$01 Keep only bit 5.
  $FDF8,$02 Jump to #R$FDED if the level hasn't changed.
N $FDFA Record the new level. The ROM uses this to make the border stripes too.
  $FDFA,$03 Flip the tape level and the border colour.
  $FDFD,$02,b$01 Keep only the border colour (bits 0-2).
  $FDFF,$02,b$01 Set bit 3.
  $FE01,$02 Do nothing, so that the border stays as it is.
  $FE03,$01 Set the carry flag, as an edge was found.
  $FE04,$01 Return.

i $FE05

c $FF00 Load Game
@ $FF00 label=Load_Game
D $FF00 Loads the three parts of the game, and then starts it. None of them has
. a header, so their addresses and lengths are all set here.
. #TABLE(default,centre,centre,centre)
. { =h Part | =h Address | =h Length }
. { Loading screen | #R$4000@main(Loading) | #N$1B00 }
. { Most of the game | #R$6300@main(Graphics_RadarSweep) | #N$547D }
. { Messages and models | #R$C2B6@main(Messaging_PressStart) | #N$1A1D }
. TABLE#
N $FF00 The result from #R$FD56 is never checked, so if a part doesn't load
. properly, this just carries on with the next one and starts the game anyway.
  $FF00,$0D Load #N$1B00 bytes to #R$4000@main(Loading).
  $FF0D,$0D Load #N$547D bytes to #R$6300@main(Graphics_RadarSweep).
N $FF1A The memory between the last two parts isn't used, so it's skipped.
  $FF1A,$0D Load #N$1A1D bytes to #R$C2B6@main(Messaging_PressStart).
  $FF27,$03 Jump to #R$B77A@main(Enter_Game).

i $FF2A
