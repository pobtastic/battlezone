; Copyright Quicksilva Ltd 1984, Atari, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @org=$4000
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
b $4000 Loading Screen
D $4000 #UDGTABLE { =h Battlezone Loading Screen. } { #SCR$02(loading) } UDGTABLE#
@ $4000 label=Loading
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

c $8000
  $8000,$03 #REGhl=#R$F97F.
  $8003,$02 #REGb=#N$00.
  $8005,$02 #REGd=#N$00.
  $8007,$02 #REGc=#N$00.
  $8009,$01 #REGe=#REGd.
  $800A,$02 Rotate #REGe right (with carry).
  $800C,$02 Rotate #REGe right (with carry).
  $800E,$02 Rotate #REGe right (with carry).
  $8010,$01 Write #REGe to *#REGhl.
  $8011,$01 Decrease #REGhl by one.
  $8012,$01 #REGa=#REGb.
  $8013,$01 RLCA.
  $8014,$01 RLCA.
  $8015,$01 RLCA.
  $8016,$01 Set the bits from #REGc.
  $8017,$02 #REGa+=#N$DF.
  $8019,$01 Write #REGa to *#REGhl.
  $801A,$01 Decrease #REGhl by one.
  $801B,$01 Increment #REGc by one.
  $801C,$01 #REGa=#REGc.
  $801D,$02 Compare #REGa with #N$08.
  $801F,$02 Jump to #R$8009 if #REGa is not zero.
  $8021,$01 Increment #REGd by one.
  $8022,$01 #REGa=#REGd.
  $8023,$02 Compare #REGa with #N$08.
  $8025,$02 Jump to #R$8007 if #REGa is not zero.
  $8027,$01 Increment #REGb by one.
  $8028,$01 #REGa=#REGb.
  $8029,$02 Compare #REGa with #N$03.
  $802B,$02 Jump to #R$8005 if #REGa is not zero.
  $802D,$02 #REGd=#N$20.
  $802F,$03 #REGhl=#R$FA00.
  $8032,$02 #REGb=#N$00.
  $8034,$02 #REGa=#N$80.
  $8036,$02 #REGc=#N$08.
  $8038,$01 Write #REGb to *#REGhl.
  $8039,$01 Increment #REGhl by one.
  $803A,$01 Write #REGa to *#REGhl.
  $803B,$01 Increment #REGhl by one.
  $803C,$01 RRCA.
  $803D,$01 Decrease #REGc by one.
  $803E,$02 Jump to #R$8038 if #REGc is not zero.
  $8040,$01 Increment #REGb by one.
  $8041,$01 Decrease #REGd by one.
  $8042,$02 Jump to #R$8036 if #REGd is not zero.
  $8044,$02 #REGd=#N$20.
  $8046,$03 #REGhl=#R$FC00.
  $8049,$02 #REGb=#N$00.
  $804B,$02 #REGa=#N$80.
  $804D,$02 #REGc=#N$08.
  $804F,$01 Write #REGa to *#REGhl.
  $8050,$01 Increment #REGhl by one.
  $8051,$01 Write #REGb to *#REGhl.
  $8052,$01 Increment #REGhl by one.
  $8053,$01 RRCA.
  $8054,$01 Decrease #REGc by one.
  $8055,$02 Jump to #R$804F if #REGc is not zero.
  $8057,$01 Increment #REGb by one.
  $8058,$01 Decrease #REGd by one.
  $8059,$02 Jump to #R$804D if #REGd is not zero.
  $805B,$01 Return.

c $805C

c $8660
R $8660 A Number of vectors to transform
  $8660,$04 Stash the current stack pointer at *#R$FE00.
  $8664,$03 Write #REGa to *#R$FE40.
  $8667,$04 #REGsp=*#R$FE38.
  $866B,$01 Switch to the shadow registers.
  $866C,$03 #REGhl=*#R$FE32.
  $866F,$04 #REGde=*#R$FE36.
  $8673,$02 Initialise the vector counter in #REGb.
  $8675,$01 Switch back to the normal registers.
  $8676,$01 Switch to the shadow registers.
  $8677,$01 #REGa=*#REGde.
  $8678,$01 Increment #REGde by one.
  $8679,$01 Exchange the shadow #REGaf register with the #REGaf register.
  $867A,$01 #REGa=*#REGde.
  $867B,$01 Increment #REGde by one.
  $867C,$05 Jump to #R$8688 if #REGa is greater than or equal to #N$01.
  $8681,$02 #REGc=#N$01.
  $8683,$04 #REGsp=*#R$FE00.
  $8687,$01 Return.

c $88EA

  $88EE,$03 Write #REGa to *#R$FE4E.
  $88F1,$02 #REGh=#N$00.
  $88F3,$01 #REGhl+=#REGhl.
  $88F4,$01 #REGhl+=#REGhl.
  $88F5,$01 Switch to the shadow registers.
  $88F6,$01 #REGb=#REGa.
  $88F7,$04 #REGde=*#R$FE42.
  $88FB,$02 #REGc=#N$00.
  $88FD,$01 Switch back to the normal registers.
  $88FE,$03 #REGa=*#R$FE74.

c $8C3C
N $8C3C #PUSHS #UDGTABLE { #SIM(start=$8C3C,stop=$8C84)#SCR$02(test) } UDGTABLE# #POPS

b $8CA0

c $94EC

c $956A

  $9603,$0D Copy #COLOUR$43 #N($00A0,$04,$04) times starting at #N$5800.

c $977E

c $AD0C Initialise Game
@ $AD0C label=Initialise_Game
D $AD0C Copies the startup table to #R$F700, then jumps to #R$B1F4.
  $AD0C,$01 Disable interrupts.
  $AD0D,$0B Copy #N($0024,$04,$04) bytes from #R$8CA0 to #R$F700.
  $AD18,$03 Jump to #R$B1F4.

b $AD1B

c $AD3E

c $B1F4 Initialise Display
@ $B1F4 label=Initialise_Display
D $B1F4 Clears the screen, sets the font, and seeds the 3D state.
  $B1F4,$05 FLASH: OFF.
  $B1F9,$06 BRIGHT: ON.
  $B1FF,$05 INVERSE: OFF.
  $B204,$05 OVER: OFF.
  $B209,$03 Call #R$8000.
  $B20C,$0D Write #N$00 to #N$1800 bytes of the screen buffer, starting at #N$4000.
  $B219,$0D Write #COLOUR$44 to #N($0300,$04,$04) bytes of the attribute buffer, starting at #N$5800.
  $B226,$0D Write #N$00 to #N($00FF,$04,$04) bytes, starting from #R$FE00.
  $B233,$06 Write #R$C9B4(#N$C8B4) to *#SKOOLKID$5C36(CHARS).
  $B239,$06 Write #N$6400 to *#R$FE60.
  $B23F,$09 Write #N($0000,$04,$04) to: #LIST { #R$FE5E } { #R$FE62 } LIST#
  $B248,$05 Write #N$30 to *#R$FE68.
  $B24D,$06 Write #N$CA28 to *#R$FE42.
  $B253,$06 Write #N$CA5E to *#R$FE46.

  $B286,$03 Call #R$88EA.

  $B2A1,$02 #REGa=#N$16.
  $B2A3,$03 Call #R$8660.

  $B2F2,$03 Jump to #R$B2D5.

c $B2F5

c $B55D
  $B55D,$03 Call #R$977E.
  $B560,$06 Write #N$50AB to *#R$94EF(#N$94F0).
  $B566,$03 #REGhl=*#R$FE76.
  $B569,$03 Call #R$94EC.
  $B56C,$03 #REGhl=#R$C2B6.
  $B56F,$02 #REGb=#N$13.
  $B571,$03 Call #R$B66C.
  $B574,$09 PRINT AT #N$15#RAW(,) #N$10.
  $B57D,$09 POINT #N$08#RAW(,) #N$53.
  $B586,$01 Return.

c $B587

  $B663,$06 Write #N$3C00 to *#SKOOLKID$5C36(CHARS).
  $B669,$03 Jump to #R$B676.

c $B66C Print Characters
R $B66C HL Address of text
R $B66C B Number of characters to print
@ $B66C label=PrintCharacters
  $B66C,$01 Load the character from *#REGhl into #REGa.
  $B66D,$02 Stash the string pointer and character counter on the stack.
  $B66F,$01 Print the character to the screen.
  $B670,$02 Restore the character counter and string pointer from the stack.
  $B672,$01 Increment the string pointer by one to point to the next character.
  $B673,$02 Decrease the character counter by one and loop back to #R$B66C until all characters have been printed.
  $B675,$01 Return.

c $B676
  $B676,$03 #REGhl=#R$C2C9.
  $B679,$02 #REGb=#N$00.
  $B67B,$03 Call #R$B66C.
  $B67E,$02 #REGb=#N$26.
  $B680,$03 Call #R$B66C.
  $B683,$02 #REGb=#N$64.

  $B689,$02,b$01 Keep only bit 1.

  $B6AA,$03 #REGhl=#R$C3EF.
  $B6AD,$02 #REGb=#N$00.
  $B6AF,$03 Call #R$B66C.
  $B6B2,$02 #REGb=#N$E2.
  $B6B4,$03 Call #R$B66C.
  $B6B7,$02 #REGb=#N$64.

  $B771,$06 Write #R$C9B4(#N$C8B4) to *#SKOOLKID$5C36(CHARS).
  $B777,$03 Jump to #R$B1F4.

c $B77A Game Entry Point
@ $B77A label=GameEntryPoint
  $B77A,$03 Jump to #R$AD0C.

b $B77D

t $C2B6
B $C2B6,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C2B9,$10 "#STR(#PC,$04,$10)".
B $C2C9,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C2CC,$09 "#STR(#PC,$04,$09)".
B $C3EF,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).

b $C602

b $C9B4 Custom Font
@ $C9B4 label=CustomFont
  $C9B4,$08 #UDG(#PC)
L $C9B4,$08,$60

b $F700

b $F97F

b $FA00

b $FC00

b $FE00

g $FE32

g $FE36

g $FE38

g $FE40

g $FE42
W $FE42,$02

g $FE46
W $FE46,$02

g $FE4E

g $FE5A

g $FE5E

g $FE60
W $FE60,$02

g $FE62

g $FE68

g $FE74

g $FE76

g $FEE4 Lives
@ $FEE4 label=Lives
B $FEE4,$01

g $FEE5

c $FF27 Game Entry Point Alias
@ $FF27 label=Alias_GameEntryPoint
  $FF27,$03 Jump to #R$B77A.

u $FF2A
