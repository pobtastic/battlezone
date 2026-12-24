; Copyright Quicksilva Ltd 1984, Atari, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $4000 @start
> $4000 @rom
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#VIEW(y,h,x=$00,w=$20)(name)#POKES$5800,$44,$0300 #SCR$02,$x,$y,$w,$h,$DF00,$5800($name))
> $4000 @expand=#DEF(#SECTION(x,w)(name)#POKES($5800,$44,$0300);($5940+$x,$46,$w);($5960+$x,$46,$w) #SCR$02,$00,$08,$20,$09,$DF00,$5800($name))
> $4000 @expand=#DEF(#MODEL(forwards,sideways,heights,points,columns,lines,direction,distance,fix=$00)(name)#PUSHS #SIM(start=$8000,stop=$805B)#POKES($FE42,$forwards&$FF);($FE43,$forwards/$100);($FE46,$sideways&$FF);($FE47,$sideways/$100);($FE34,$heights&$FF);($FE35,$heights/$100);$FE32,$82;$FE33,$DD;$FE36,$32;$FE37,$DE;($FE38,$columns&$FF);($FE39,$columns/$100);($FE3A,($columns+$38)&$FF);($FE3B,($columns+$38)/$100);($FE02,$lines&$FF);($FE03,$lines/$100);$FE4A,$00,$02;($FE4C,$distance&$FF);($FE4D,$distance/$100)#SIM(start=$9BA7,stop=$9BAA,a=$points,hl=$direction,sp=$FF00)#SIM(start=$9BC9,stop=$9BCC,a=$points-$04,sp=$FF00)#IF($fix)(#SIM(start=$fix,stop=$A576))#SIM(start=$9C5E,stop=$9C61,sp=$FF00)#VIEW$08,$0B,$08,$10($name)#POPS)
> $4000 @expand=#DEF(#SAUCER(frame)(name)#PUSHS #SIM(start=$8000,stop=$805B)#POKES$FE8E,$00,$03;$FE91,$20;$FE92,$frame;$FE02,$38;$FE03,$D3#SIM(start=$9D75,stop=$9DF2,sp=$FF00)#SIM(start=$9E34,stop=$9E37,sp=$FF00)#VIEW$08,$0B,$08,$10($name)#POPS)
> $4000 @expand=#DEF(#ANIMATE(delay,count=$50,hold=$00)(name=$a)#FRAMES#(($name-1,$delay;#FOR$02,$count||x|$name-x|;||#IF($hold)||;$name-#EVAL($count),$hold||))($name-animation))
> $4000 @expand=#DEF(#IMG()(path,alt) #HTML(<img alt="$alt" src="../#IF({vars[pub]}>2)(../)images/$path.png"/>))
> $4000 @expand=#DEF(#EXPLODE(start)(name)#PUSHS #SIM(start=$8000,stop=$805B)#POKES$FE5E,$00,$07;$FE7C,$00,$0C;$FE8E,$00,$04;$FE61,$38;$FE81,$38;$FE91,$38;$FE6A,$80;$FE6C,$80#SIM(start=$start,stop=$A9A9,sp=$FF00)#FOR$01,$17||@@|#SIM(start=$8C5E,stop=$8C84)#SIM(start=$A5C1,stop=$A5C4,a=$00,f=$00,sp=$FF00)#VIEW$06,$09,$03,$19(*$name-@@)||#ANIMATE$08,$17($name)#POPS)
> $4000 @expand=#DEF(#RADAR(addr)(name)#PUSHS #POKES$4000,$00,$1800;$5800,$43,$0300 #SIM(start=$90E0,stop=$90E6,sp=$addr)#SCR$02,$0C,$00,$08,$05($name*)#POPS)
> $4000 @expand=#DEF(#SCENE #PUSHS #SIM(start=$8000,stop=$805B)#SIM(start=$AD0D,stop=$AD18,sp=$FF00)#POKES$FEEC,$00;$4000,$00,$1800;$5800,$44,$0300 #SIM(start=$B0D7,stop=$A675,sp=$FF00,r=$28)#POKES$FE5E,$00;$FE5F,$FD;$FE60,$00;$FE61,$18;$FE62,$30;$FE63,$00;$FE98,$00;$FE99,$05;$FE9A,$00;$FE9B,$20 #SIM(start=$A692,stop=$A5AE,a=$00))
> $4000 @expand=#DEF(#TEXTSCREEN(font=$C8B4) #PUSHS #SIM(start=$8000,stop=$805B)#SIM(start=$AD0D,stop=$AD18,sp=$FF00)#POKES($4000,$00,$1800);($5800,$44,$0300);($5C36,$font&$FF);($5C37,$font/$100);$5C51,$B6;$5C52,$5C;$5C6B,$02;$5C8D,$44;$5C8F,$44;$5CB6,$F4;$5CB7,$09 )
> $4000 @set-handle-unsupported-macros=1
b $4000 Loading Screen
@ $4000 org=$4000
@ $4000 label=Loading
N $4000 #UDGTABLE
. { =h Battlezone Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

b $6300 Graphics: Radar Sweep
@ $6300 org=$6300
@ $6300 label=Graphics_RadarSweep
D $6300 The #N$18 frames of the radar's sweeping line, as used by #R$90BA. Each
. frame starts with the angle of the sweep and the number of bytes to draw,
. followed by the screen address and the pixels for each of those bytes. The
. frames end with a zero word.
E $6300 #UDGTABLE { #ANIMATE$05,$18(radar) } UDGTABLE#
N $6300 Frame #N$01.
  $6300,$01 Angle.
  $6301,$01 Number of bytes to draw.
  $6302,$4C,$04 #RADAR$6300(radar-1)
N $634E Frame #N$02.
  $634E,$01 Angle.
  $634F,$01 Number of bytes to draw.
  $6350,$4C,$04 #RADAR$634E(radar-2)
N $639C Frame #N$03.
  $639C,$01 Angle.
  $639D,$01 Number of bytes to draw.
  $639E,$48,$04 #RADAR$639C(radar-3)
N $63E6 Frame #N$04.
  $63E6,$01 Angle.
  $63E7,$01 Number of bytes to draw.
  $63E8,$44,$04 #RADAR$63E6(radar-4)
N $642C Frame #N$05.
  $642C,$01 Angle.
  $642D,$01 Number of bytes to draw.
  $642E,$38,$04 #RADAR$642C(radar-5)
N $6466 Frame #N$06.
  $6466,$01 Angle.
  $6467,$01 Number of bytes to draw.
  $6468,$24,$04 #RADAR$6466(radar-6)
N $648C Frame #N$07.
  $648C,$01 Angle.
  $648D,$01 Number of bytes to draw.
  $648E,$0C,$04 #RADAR$648C(radar-7)
N $649A Frame #N$08.
  $649A,$01 Angle.
  $649B,$01 Number of bytes to draw.
  $649C,$24,$04 #RADAR$649A(radar-8)
N $64C0 Frame #N$09.
  $64C0,$01 Angle.
  $64C1,$01 Number of bytes to draw.
  $64C2,$38,$04 #RADAR$64C0(radar-9)
N $64FA Frame #N$0A.
  $64FA,$01 Angle.
  $64FB,$01 Number of bytes to draw.
  $64FC,$4C,$04 #RADAR$64FA(radar-10)
N $6548 Frame #N$0B.
  $6548,$01 Angle.
  $6549,$01 Number of bytes to draw.
  $654A,$50,$04 #RADAR$6548(radar-11)
N $659A Frame #N$0C.
  $659A,$01 Angle.
  $659B,$01 Number of bytes to draw.
  $659C,$54,$04 #RADAR$659A(radar-12)
N $65F0 Frame #N$0D.
  $65F0,$01 Angle.
  $65F1,$01 Number of bytes to draw.
  $65F2,$54,$04 #RADAR$65F0(radar-13)
N $6646 Frame #N$0E.
  $6646,$01 Angle.
  $6647,$01 Number of bytes to draw.
  $6648,$54,$04 #RADAR$6646(radar-14)
N $669C Frame #N$0F.
  $669C,$01 Angle.
  $669D,$01 Number of bytes to draw.
  $669E,$50,$04 #RADAR$669C(radar-15)
N $66EE Frame #N$10.
  $66EE,$01 Angle.
  $66EF,$01 Number of bytes to draw.
  $66F0,$4C,$04 #RADAR$66EE(radar-16)
N $673C Frame #N$11.
  $673C,$01 Angle.
  $673D,$01 Number of bytes to draw.
  $673E,$3C,$04 #RADAR$673C(radar-17)
N $677A Frame #N$12.
  $677A,$01 Angle.
  $677B,$01 Number of bytes to draw.
  $677C,$28,$04 #RADAR$677A(radar-18)
N $67A4 Frame #N$13.
  $67A4,$01 Angle.
  $67A5,$01 Number of bytes to draw.
  $67A6,$10,$04 #RADAR$67A4(radar-19)
N $67B6 Frame #N$14.
  $67B6,$01 Angle.
  $67B7,$01 Number of bytes to draw.
  $67B8,$28,$04 #RADAR$67B6(radar-20)
N $67E0 Frame #N$15.
  $67E0,$01 Angle.
  $67E1,$01 Number of bytes to draw.
  $67E2,$38,$04 #RADAR$67E0(radar-21)
N $681A Frame #N$16.
  $681A,$01 Angle.
  $681B,$01 Number of bytes to draw.
  $681C,$44,$04 #RADAR$681A(radar-22)
N $6860 Frame #N$17.
  $6860,$01 Angle.
  $6861,$01 Number of bytes to draw.
  $6862,$48,$04 #RADAR$6860(radar-23)
N $68AA Frame #N$18.
  $68AA,$01 Angle.
  $68AB,$01 Number of bytes to draw.
  $68AC,$4C,$04 #RADAR$68AA(radar-24)
W $68F8,$02 Terminator.

u $68FA
S $68FA,$06

b $6900 Graphics: Landscape
@ $6900 label=Graphics_Landscape
D $6900 The mountains and the volcano which surround the battlefield. There are
. #N$0100 columns, each two tiles high, for a complete turn. The first #N$20
. columns are repeated at the end, so that a full screen's width can always be
. copied in one go.
N $6900 #UDGTABLE(default,centre)
. { #UDGARRAY$20,$44,$02($6901-$6AF1-$10;$6909-$6AF9-$10)(landscape-1) }
. { #UDGARRAY$20,$44,$02($6B01-$6CF1-$10;$6B09-$6CF9-$10)(landscape-2) }
. { #UDGARRAY$20,$44,$02($6D01-$6EF1-$10;$6D09-$6EF9-$10)(landscape-3) }
. { #UDGARRAY$20,$44,$02($6F01-$70F1-$10;$6F09-$70F9-$10)(landscape-4) }
. { #UDGARRAY$20,$44,$02($7101-$72F1-$10;$7109-$72F9-$10)(landscape-5) }
. { #UDGARRAY$20,$44,$02($7301-$74F1-$10;$7309-$74F9-$10)(landscape-6) }
. { #UDGARRAY$20,$44,$02($7501-$76F1-$10;$7509-$76F9-$10)(landscape-7) }
. { #UDGARRAY$20,$44,$02($7701-$78F1-$10;$7709-$78F9-$10)(landscape-8) }
. UDGTABLE#
  $6900,$01 Unused.
  $6901,$08 #UDG(#PC)
L $6901,$08,$023F
  $7AF9,$07 The last tile, which also uses the first byte of #R$7B00.

b $7B00 Arctangent Table
@ $7B00 label=Table_Arctangent
D $7B00 Converts the ratio between two distances (in units of 1/#N$0100) into an
. angle, where a complete turn is #N$0100. #R$938A uses this to find the
. direction of an object.
  $7B00,$0100,$10

b $7C00 Sine And Cosine Table
@ $7C00 label=Table_SineCosine
D $7C00 For each of the #N$0100 angles in a complete turn there's a word for the
. cosine, and then a word for the sine. The top bit is the sign, and the other
. bits are a fraction. #R$88EA uses this to turn a model.
W $7C00,$0400,$04

c $8000 Create Lookup Tables
@ $8000 label=Create_LookupTables
D $8000 Creates the tables which the line drawing uses to turn a position into a
. screen buffer address and a pixel.
  $8000,$03 Point #REGhl at the end of #R$F800, as this table is filled in
. backwards.
  $8003,$02 Start with the first of the three thirds of the screen.
N $8005 Each third has eight character rows.
@ $8005 label=Create_LookupTables_Third_Loop
  $8005,$02 Start with the first character row.
N $8007 Each character row has eight pixel rows.
@ $8007 label=Create_LookupTables_CharacterRow_Loop
  $8007,$02 Start with the first pixel row.
N $8009 The low byte is the character row multiplied by #N$20.
@ $8009 label=Create_LookupTables_PixelRow_Loop
  $8009,$09 Store the low byte of the address.
  $8012,$09 Store the high byte, which is for #R$DF00 rather than for the screen
. itself.
  $801B,$06 Move on to the next pixel row, and jump back to #R$8009 until all
. #N$08 are done.
  $8021,$06 Move on to the next character row, and jump back to #R$8007 until
. all #N$08 are done.
  $8027,$06 Move on to the next third, and jump back to #R$8005 until all #N$03
. are done.
N $802D Next, the table of columns and pixels for lines which go to the right.
  $802D,$02 Set a counter for the #N$20 columns.
  $802F,$03 Point #REGhl at #R$FA00.
  $8032,$04 Start at the leftmost pixel of the first column.
@ $8036 label=Create_LookupTables_Rightwards_Column_Loop
  $8036,$02 Set a counter for the #N$08 pixels in each column.
@ $8038 label=Create_LookupTables_Rightwards_Pixel_Loop
  $8038,$04 Store the column, followed by the pixel.
  $803C,$04 Move one pixel to the right, and jump back to #R$8038 until the
. column is finished.
  $8040,$04 Move on to the next column, and jump back to #R$8036 until they're
. all done.
N $8044 The last table is the same, but with each pair of bytes swapped. It's
. for lines which go to the left, as these read the table backwards.
  $8044,$02 Set a counter for the #N$20 columns.
  $8046,$03 Point #REGhl at #R$FC00.
  $8049,$04 Start at the leftmost pixel of the first column.
@ $804D label=Create_LookupTables_Leftwards_Column_Loop
  $804D,$02 Set a counter for the #N$08 pixels in each column.
@ $804F label=Create_LookupTables_Leftwards_Pixel_Loop
  $804F,$04 Store the pixel, followed by the column.
  $8053,$04 Move one pixel to the right, and jump back to #R$804F until the
. column is finished.
  $8057,$04 Move on to the next column, and jump back to #R$804D until they're
. all done.
  $805B,$01 Return.

c $805C Draw Lines
@ $805C label=Draw_Lines
D $805C Draws a list of lines in the buffer at #R$DF00. The list at *#R$FE02
. starts with the number of lines. Each line is four pointers: to the vertical
. positions of its two ends, and then to their horizontal positions. All
. positions are relative to the centre of the view.
N $805C #REGsp is used to read the list quickly, so the real stack pointer has
. to be kept safe.
N $805C A tank being drawn, one line at a time:
. #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE42,$8A;$FE43,$D9;$FE46,$7E;$FE47,$DA;$FE34,$72;$FE35,$DB
. #POKES$FE32,$82;$FE33,$DD;$FE36,$32;$FE37,$DE;$FE38,$B0;$FE39,$DE
. #POKES$FE3A,$E8;$FE3B,$DE;$FE02,$52;$FE03,$D0;$FE4A,$00,$02
. #POKES$FE4C,$00;$FE4D,$12
. #SIM(start=$9BA7,stop=$9BAA,a=$10,hl=$20,sp=$FF00)
. #SIM(start=$9BC9,stop=$9BCC,a=$0C,sp=$FF00)
. #SIM(start=$805C,stop=$8631)#VIEW$08,$0B,$08,$10(*draw-lines-1)
. #FOR$02,$11||@@|#SIM(start=$8631,stop=$8631)
. #VIEW$08,$0B,$08,$10(*draw-lines-@@)||
. #ANIMATE$0A,$11,$64(draw-lines)#POPS }
. UDGTABLE#
  $805C,$03 Fetch *#R$FE02.
  $805F,$04 Store the number of lines at *#R$FE04.
  $8063,$04 Move *#R$FE02 on to the first line.
  $8067,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
N $806B Draw the next line in the list.
@ $806B label=Draw_Lines_Loop
  $806B,$04 Point #REGsp at the next line.
  $806F,$05 Send *#R$FE74 to the speaker, which buzzes while the enemy is on
. the radar's sweep.
  $8074,$04 Fetch the vertical position of the first end into #REGde.
  $8078,$04 Fetch the vertical position of the second end into #REGbc.
  $807C,$0A Jump to #R$80B3 if the first end isn't above the second end.
  $8086,$0A Store the height of the line, as a positive number, at *#R$FE12.
  $8090,$0A Swap the two vertical positions over, so that the line is always
. drawn in the same direction.
  $809A,$08 Fetch the horizontal position of the first end, and store it at
. *#R$FE08.
  $80A2,$08 Fetch the horizontal position of the second end, and store it at
. *#R$FE0A.
  $80AA,$07 Store the width of the line at *#R$FE0C. This is negative if the
. line goes to the left.
  $80B1,$02 Jump to #R$80D1.
N $80B3 The ends are already in the right order, so #REGhl holds the height of
. the line.
@ $80B3 label=Draw_Lines_EndsInOrder
  $80B3,$04 Store the vertical position of the second end at *#R$FE0E.
  $80B7,$03 Store the height of the line at *#R$FE12.
  $80BA,$08 Fetch the horizontal position of the first end, and store it at
. *#R$FE0A.
  $80C2,$08 Fetch the horizontal position of the second end, and store it at
. *#R$FE08.
  $80CA,$07 Store the width of the line at *#R$FE0C.
N $80D1 Move the line so that it's relative to the top left of the view instead
. of the centre, and throw it away if it's completely outside.
@ $80D1 label=Draw_Lines_CentreRows
  $80D1,$04 Remember where the next line starts.
  $80D5,$04 Restore the real stack pointer.
  $80D9,$03 The centre is #N$56 rows down.
  $80DC,$04 Work out the row for the bottom of the line.
  $80E0,$03 Turn the speaker off.
  $80E3,$05 Jump to #R$8631 if the whole line is above the view.
  $80E8,$03 Store the result at *#R$FE10.
  $80EB,$0E Jump to #R$8631 if the whole line is below the view, which is #N$98
. rows high.
  $80F9,$04 Store the result at *#R$FE0E.
  $80FD,$07 Jump to #R$810B unless the line might be vertical.
  $8104,$05 Jump to #R$85C7 if the line is exactly vertical.
  $8109,$02 Jump to #R$810E.
N $810B Lines which go to the left are handled separately.
@ $810B label=Draw_Lines_TestDirection
  $810B,$03 Jump to #R$813D if the line goes to the left.
N $810E This line goes to the right. The centre is #N$80 pixels across.
@ $810E label=Draw_Lines_Rightwards
  $810E,$03 The centre is #N$80 columns across.
  $8111,$0A Jump to #R$8631 if the whole line is off the right of the view.
  $811B,$04 Store the column where the line starts at *#R$FE08.
  $811F,$0A Jump to #R$8631 if the whole line is off the left of the view.
  $8129,$04 Store the column where the line ends at *#R$FE0A.
  $812D,$0D Jump to #R$839D if the line is wider than it is high.
  $813A,$03 Jump to #R$8179.
N $813D This line goes to the left, so make its width positive.
@ $813D label=Draw_Lines_Leftwards
  $813D,$0D Negate *#R$FE0C.
  $814A,$0D Jump to #R$8631 if the whole line is off the right of the view.
  $8157,$04 Store the column where the line ends at *#R$FE0A.
  $815B,$0A Jump to #R$8631 if the whole line is off the left of the view.
  $8165,$04 Store the column where the line starts at *#R$FE08.
  $8169,$0D Jump to #R$84B3 if the line is wider than it is high.
  $8176,$03 Jump to #R$828A.
N $8179 This is a steep line going to the right. It has one pixel on every row,
. so the slope is its width divided by its height.
@ $8179 label=Draw_SteepLine_Right
  $8179,$03 Fetch *#R$FE0C.
  $817C,$04 Jump to #R$8184 if either size needs more than one byte.
  $8180,$04 Move the sizes to the high bytes, to keep as much accuracy as
. possible.
N $8184 Scale both sizes up until the top bit of one of them is set.
@ $8184 label=Draw_SteepLine_Right_Scale_Loop
  $8184,$02,b$01 Keep only bit 7.
  $8186,$02 Jump to #R$8194 if either size is now as large as it can be.
  $8188,$0C Double both sizes, and jump back to #R$8184 to check them again.
N $8194 Divide the width by the height, one bit at a time. The slope is built up
. in #REGh.
@ $8194 label=Draw_SteepLine_Right_Divide
  $8194,$03 Fetch the size to divide, and start with nothing in the result.
  $8197,$05 Double the remainder, and bring in the next bit.
  $819C,$03 Jump to #R$81A1 if there isn't enough to subtract.
@ $819F label=Draw_SteepLine_Right_Divide_FirstBit_Subtract
  $819F,$02 Subtract, and set this bit of the result.
@ $81A1 label=Draw_SteepLine_Right_Divide_SecondBit
  $81A1,$05 Double the remainder, and bring in the next bit.
  $81A6,$03 Jump to #R$81AB if there isn't enough to subtract.
@ $81A9 label=Draw_SteepLine_Right_Divide_SecondBit_Subtract
  $81A9,$02 Subtract, and set this bit of the result.
@ $81AB label=Draw_SteepLine_Right_Divide_ThirdBit
  $81AB,$05 Double the remainder, and bring in the next bit.
  $81B0,$03 Jump to #R$81B5 if there isn't enough to subtract.
@ $81B3 label=Draw_SteepLine_Right_Divide_ThirdBit_Subtract
  $81B3,$02 Subtract, and set this bit of the result.
@ $81B5 label=Draw_SteepLine_Right_Divide_FourthBit
  $81B5,$05 Double the remainder, and bring in the next bit.
  $81BA,$03 Jump to #R$81BF if there isn't enough to subtract.
@ $81BD label=Draw_SteepLine_Right_Divide_FourthBit_Subtract
  $81BD,$02 Subtract, and set this bit of the result.
@ $81BF label=Draw_SteepLine_Right_Divide_FifthBit
  $81BF,$05 Double the remainder, and bring in the next bit.
  $81C4,$03 Jump to #R$81C9 if there isn't enough to subtract.
@ $81C7 label=Draw_SteepLine_Right_Divide_FifthBit_Subtract
  $81C7,$02 Subtract, and set this bit of the result.
@ $81C9 label=Draw_SteepLine_Right_Divide_SixthBit
  $81C9,$05 Double the remainder, and bring in the next bit.
  $81CE,$03 Jump to #R$81D3 if there isn't enough to subtract.
@ $81D1 label=Draw_SteepLine_Right_Divide_SixthBit_Subtract
  $81D1,$02 Subtract, and set this bit of the result.
@ $81D3 label=Draw_SteepLine_Right_Divide_SeventhBit
  $81D3,$05 Double the remainder, and bring in the next bit.
  $81D8,$03 Jump to #R$81DD if there isn't enough to subtract.
@ $81DB label=Draw_SteepLine_Right_Divide_SeventhBit_Subtract
  $81DB,$02 Subtract, and set this bit of the result.
@ $81DD label=Draw_SteepLine_Right_Divide_EighthBit
  $81DD,$05 Double the remainder, and bring in the next bit.
  $81E2,$03 Jump to #R$81E7 if there isn't enough to subtract.
@ $81E5 label=Draw_SteepLine_Right_Divide_EighthBit_Subtract
  $81E5,$02 Subtract, and set this bit of the result.
N $81E7 The slope is known, so work out how many rows to draw.
@ $81E7 label=Draw_SteepLine_Right_CountRows
  $81E7,$01 Fetch the last part of the slope.
  $81E8,$11 Limit the count of rows to the bottom of the view.
@ $81F9 label=Draw_SteepLine_Right_Start
  $81F9,$0C Fetch the first row and column, and start with nothing in the
. running total.
N $8205 Skip the part of the line which is outside of the view, two rows at a
. time.
@ $8205 label=Draw_SteepLine_Right_Skip_Loop
  $8205,$06 Jump to #R$8212 if this row is still above the view.
  $820B,$05 Jump to #R$8218 if this column is still to the left of the view.
  $8210,$02 Jump to #R$822F.
N $8212 The row isn't in view yet, but the line may have already gone off the
. right.
@ $8212 label=Draw_SteepLine_Right_Skip_TestColumn
  $8212,$06 Jump to #R$862F if the line has left the view.
N $8218 Move on by two rows, moving across whenever the running total overflows.
@ $8218 label=Draw_SteepLine_Right_Skip_NextRows
  $8218,$02 Move down by two rows.
  $821A,$05 Add the slope for the first row.
@ $821F label=Draw_SteepLine_Right_Skip_SecondRow
  $821F,$04 Add the slope for the second row.
@ $8223 label=Draw_SteepLine_Right_Skip_Count
  $8223,$09 Count both rows, and jump back to #R$8205 if there are still some
. left.
N $822C The line ran out before it reached the view.
  $822C,$03 Jump to #R$8630.
N $822F The row and the column are both in range, except that the column could
. be too far to the right.
@ $822F label=Draw_SteepLine_Right_TestColumn
  $822F,$03 Jump to #R$862F if the column is off the right of the view.
  $8232,$06 Jump to #R$8630 if there are no rows left.
  $8238,$1D Point #REGbc at this row in #R$F800, and #REGde at this column in
. #R$FA00.
N $8255 Draw one row at a time.
@ $8255 label=Draw_SteepLine_Right_Loop
  $8255,$05 Add the slope, and jump to #R$8273 if the line stays in the same
. column.
N $825A The running total overflowed, so move one pixel to the right.
  $825A,$04 Jump to #R$862F if the line has gone off the right of the view.
  $825E,$0F Fetch the address of this row and column, and merge the pixel into
. the buffer.
  $826D,$03 Move on to the next row, and jump back to #R$8255 until they're all
. done.
N $8270 Every row has been drawn.
  $8270,$03 Jump to #R$862F.
N $8273 Draw directly below the last pixel.
@ $8273 label=Draw_SteepLine_Right_DrawBelow
M $8273,$11 Combine the new row with the same column, and merge the pixel into
. the buffer.
  $8273,$05
  $8278,$02,b$01 Keep only bits 0-4.
  $827A,$0A
  $8284,$03 Move on to the next row, and jump back to #R$8255 until they're all
. done.
N $8287 Every row has been drawn.
  $8287,$03 Jump to #R$862F.
N $828A This is a steep line going to the left. It works in the same way as
. #R$8179, but moves the other way across the view.
@ $828A label=Draw_SteepLine_Left
  $828A,$03 Fetch *#R$FE0C.
  $828D,$04 Jump to #R$8295 if either size needs more than one byte.
  $8291,$04 Move the sizes to the high bytes, to keep as much accuracy as
. possible.
N $8295 Scale both sizes up until the top bit of one of them is set.
@ $8295 label=Draw_SteepLine_Left_Scale_Loop
  $8295,$02,b$01 Keep only bit 7.
  $8297,$02 Jump to #R$82A5 if either size is now as large as it can be.
  $8299,$0C Double both sizes, and jump back to #R$8295 to check them again.
N $82A5 Divide the width by the height, one bit at a time. The slope is built up
. in #REGh.
@ $82A5 label=Draw_SteepLine_Left_Divide
  $82A5,$03 Fetch the size to divide, and start with nothing in the result.
  $82A8,$05 Double the remainder, and bring in the next bit.
  $82AD,$03 Jump to #R$82B2 if there isn't enough to subtract.
@ $82B0 label=Draw_SteepLine_Left_Divide_FirstBit_Subtract
  $82B0,$02 Subtract, and set this bit of the result.
@ $82B2 label=Draw_SteepLine_Left_Divide_SecondBit
  $82B2,$05 Double the remainder, and bring in the next bit.
  $82B7,$03 Jump to #R$82BC if there isn't enough to subtract.
@ $82BA label=Draw_SteepLine_Left_Divide_SecondBit_Subtract
  $82BA,$02 Subtract, and set this bit of the result.
@ $82BC label=Draw_SteepLine_Left_Divide_ThirdBit
  $82BC,$05 Double the remainder, and bring in the next bit.
  $82C1,$03 Jump to #R$82C6 if there isn't enough to subtract.
@ $82C4 label=Draw_SteepLine_Left_Divide_ThirdBit_Subtract
  $82C4,$02 Subtract, and set this bit of the result.
@ $82C6 label=Draw_SteepLine_Left_Divide_FourthBit
  $82C6,$05 Double the remainder, and bring in the next bit.
  $82CB,$03 Jump to #R$82D0 if there isn't enough to subtract.
@ $82CE label=Draw_SteepLine_Left_Divide_FourthBit_Subtract
  $82CE,$02 Subtract, and set this bit of the result.
@ $82D0 label=Draw_SteepLine_Left_Divide_FifthBit
  $82D0,$05 Double the remainder, and bring in the next bit.
  $82D5,$03 Jump to #R$82DA if there isn't enough to subtract.
@ $82D8 label=Draw_SteepLine_Left_Divide_FifthBit_Subtract
  $82D8,$02 Subtract, and set this bit of the result.
@ $82DA label=Draw_SteepLine_Left_Divide_SixthBit
  $82DA,$05 Double the remainder, and bring in the next bit.
  $82DF,$03 Jump to #R$82E4 if there isn't enough to subtract.
@ $82E2 label=Draw_SteepLine_Left_Divide_SixthBit_Subtract
  $82E2,$02 Subtract, and set this bit of the result.
@ $82E4 label=Draw_SteepLine_Left_Divide_SeventhBit
  $82E4,$05 Double the remainder, and bring in the next bit.
  $82E9,$03 Jump to #R$82EE if there isn't enough to subtract.
@ $82EC label=Draw_SteepLine_Left_Divide_SeventhBit_Subtract
  $82EC,$02 Subtract, and set this bit of the result.
@ $82EE label=Draw_SteepLine_Left_Divide_EighthBit
  $82EE,$05 Double the remainder, and bring in the next bit.
  $82F3,$03 Jump to #R$82F8 if there isn't enough to subtract.
@ $82F6 label=Draw_SteepLine_Left_Divide_EighthBit_Subtract
  $82F6,$02 Subtract, and set this bit of the result.
N $82F8 The slope is known, so work out how many rows to draw.
@ $82F8 label=Draw_SteepLine_Left_CountRows
  $82F8,$01 Fetch the last part of the slope.
  $82F9,$11 Limit the count of rows to the bottom of the view.
@ $830A label=Draw_SteepLine_Left_Start
  $830A,$0C Fetch the first row and column, and start with nothing in the
. running total.
N $8316 Skip the part of the line which is outside of the view, two rows at a
. time.
@ $8316 label=Draw_SteepLine_Left_Skip_Loop
  $8316,$06 Jump to #R$8324 if this row is still above the view.
  $831C,$06 Jump to #R$8329 if this column is still to the right of the view.
  $8322,$02 Jump to #R$8340.
N $8324 The row isn't in view yet, but the line may have already gone off the
. left.
@ $8324 label=Draw_SteepLine_Left_Skip_TestColumn
  $8324,$05 Jump to #R$862F if the line has left the view.
N $8329 Move on by two rows, moving across whenever the running total overflows.
@ $8329 label=Draw_SteepLine_Left_Skip_NextRows
  $8329,$02 Move down by two rows.
  $832B,$05 Add the slope for the first row.
@ $8330 label=Draw_SteepLine_Left_Skip_SecondRow
  $8330,$04 Add the slope for the second row.
@ $8334 label=Draw_SteepLine_Left_Skip_Count
  $8334,$09 Count both rows, and jump back to #R$8316 if there are still some
. left.
N $833D The line ran out before it reached the view.
  $833D,$03 Jump to #R$8630.
N $8340 The row is in range, so check the column.
@ $8340 label=Draw_SteepLine_Left_TestColumn
  $8340,$04 Jump to #R$862F if the column is off the left of the view.
  $8344,$06 Jump to #R$8630 if there are no rows left.
  $834A,$1E Point #REGbc at this row in #R$F800, and #REGde at this column in
. #R$FC00.
N $8368 Draw one row at a time.
@ $8368 label=Draw_SteepLine_Left_Loop
  $8368,$05 Add the slope, and jump to #R$8386 if the line stays in the same
. column.
N $836D The running total overflowed, so move one pixel to the left.
  $836D,$04 Jump to #R$862F if the line has gone off the left of the view.
  $8371,$0F Fetch the address of this row and column, and merge the pixel into
. the buffer.
  $8380,$03 Move on to the next row, and jump back to #R$8368 until they're all
. done.
N $8383 Every row has been drawn.
  $8383,$03 Jump to #R$862F.
N $8386 Draw directly below the last pixel.
@ $8386 label=Draw_SteepLine_Left_DrawBelow
M $8386,$11 Combine the new row with the same column, and merge the pixel into
. the buffer.
  $8386,$05
  $838B,$02,b$01 Keep only bits 0-4.
  $838D,$0A
  $8397,$03 Move on to the next row, and jump back to #R$8368 until they're all
. done.
N $839A Every row has been drawn.
  $839A,$03 Jump to #R$862F.
N $839D This is a shallow line going to the right. It has one pixel in every
. column, so the slope is its height divided by its width.
@ $839D label=Draw_ShallowLine_Right
  $839D,$03 Fetch *#R$FE0C.
  $83A0,$01 Swap the two sizes over, so that the smaller one is divided.
  $83A1,$04 Jump to #R$83A9 if either size needs more than one byte.
  $83A5,$04 Move the sizes to the high bytes, to keep as much accuracy as
. possible.
N $83A9 Scale both sizes up until the top bit of one of them is set.
@ $83A9 label=Draw_ShallowLine_Right_Scale_Loop
  $83A9,$02,b$01 Keep only bit 7.
  $83AB,$02 Jump to #R$83B9 if either size is now as large as it can be.
  $83AD,$0C Double both sizes, and jump back to #R$83A9 to check them again.
N $83B9 Divide the height by the width, one bit at a time. The slope is built up
. in #REGh.
@ $83B9 label=Draw_ShallowLine_Right_Divide
  $83B9,$03 Fetch the size to divide, and start with nothing in the result.
  $83BC,$05 Double the remainder, and bring in the next bit.
  $83C1,$03 Jump to #R$83C6 if there isn't enough to subtract.
@ $83C4 label=Draw_ShallowLine_Right_Divide_FirstBit_Subtract
  $83C4,$02 Subtract, and set this bit of the result.
@ $83C6 label=Draw_ShallowLine_Right_Divide_SecondBit
  $83C6,$05 Double the remainder, and bring in the next bit.
  $83CB,$03 Jump to #R$83D0 if there isn't enough to subtract.
@ $83CE label=Draw_ShallowLine_Right_Divide_SecondBit_Subtract
  $83CE,$02 Subtract, and set this bit of the result.
@ $83D0 label=Draw_ShallowLine_Right_Divide_ThirdBit
  $83D0,$05 Double the remainder, and bring in the next bit.
  $83D5,$03 Jump to #R$83DA if there isn't enough to subtract.
@ $83D8 label=Draw_ShallowLine_Right_Divide_ThirdBit_Subtract
  $83D8,$02 Subtract, and set this bit of the result.
@ $83DA label=Draw_ShallowLine_Right_Divide_FourthBit
  $83DA,$05 Double the remainder, and bring in the next bit.
  $83DF,$03 Jump to #R$83E4 if there isn't enough to subtract.
@ $83E2 label=Draw_ShallowLine_Right_Divide_FourthBit_Subtract
  $83E2,$02 Subtract, and set this bit of the result.
@ $83E4 label=Draw_ShallowLine_Right_Divide_FifthBit
  $83E4,$05 Double the remainder, and bring in the next bit.
  $83E9,$03 Jump to #R$83EE if there isn't enough to subtract.
@ $83EC label=Draw_ShallowLine_Right_Divide_FifthBit_Subtract
  $83EC,$02 Subtract, and set this bit of the result.
@ $83EE label=Draw_ShallowLine_Right_Divide_SixthBit
  $83EE,$05 Double the remainder, and bring in the next bit.
  $83F3,$03 Jump to #R$83F8 if there isn't enough to subtract.
@ $83F6 label=Draw_ShallowLine_Right_Divide_SixthBit_Subtract
  $83F6,$02 Subtract, and set this bit of the result.
@ $83F8 label=Draw_ShallowLine_Right_Divide_SeventhBit
  $83F8,$05 Double the remainder, and bring in the next bit.
  $83FD,$03 Jump to #R$8402 if there isn't enough to subtract.
@ $8400 label=Draw_ShallowLine_Right_Divide_SeventhBit_Subtract
  $8400,$02 Subtract, and set this bit of the result.
@ $8402 label=Draw_ShallowLine_Right_Divide_EighthBit
  $8402,$05 Double the remainder, and bring in the next bit.
  $8407,$03 Jump to #R$840C if there isn't enough to subtract.
@ $840A label=Draw_ShallowLine_Right_Divide_EighthBit_Subtract
  $840A,$02 Subtract, and set this bit of the result.
N $840C The slope is known, so work out how many columns to draw.
@ $840C label=Draw_ShallowLine_Right_CountColumns
  $840C,$01 Fetch the last part of the slope.
  $840D,$11 Limit the count of columns to the right of the view.
@ $841E label=Draw_ShallowLine_Right_Start
  $841E,$11 Fetch the first column and row, and start with nothing in the
. running total. #REGhl is negative until the line goes off the bottom of the
. view.
N $842F Skip the part of the line which is outside of the view, two columns at a
. time.
@ $842F label=Draw_ShallowLine_Right_Skip_Loop
  $842F,$05 Jump to #R$843C if this column is still to the left of the view.
  $8434,$06 Jump to #R$8442 if this row is still above the view.
  $843A,$02 Jump to #R$845B.
N $843C The column isn't in view yet, but the line may have already gone off the
. bottom.
@ $843C label=Draw_ShallowLine_Right_Skip_TestRow
  $843C,$06 Jump to #R$862F if the line has left the view.
N $8442 Move on by two columns, moving down whenever the running total
. overflows.
@ $8442 label=Draw_ShallowLine_Right_Skip_NextColumns
  $8442,$06 Add the slope for the first column.
@ $8448 label=Draw_ShallowLine_Right_Skip_SecondColumn
  $8448,$05 Add the slope for the second column.
@ $844D label=Draw_ShallowLine_Right_Skip_Count
  $844D,$0B Count both columns, and jump back to #R$842F if there are still some
. left.
N $8458 The line ran out before it reached the view.
  $8458,$03 Jump to #R$8630.
N $845B The column and the row are both in range, except that the row could be
. too far down.
@ $845B label=Draw_ShallowLine_Right_TestRow
  $845B,$03 Jump to #R$862F if the row is off the bottom of the view.
  $845E,$06 Jump to #R$8630 if there are no columns left.
  $8464,$1E Point #REGbc at this row in #R$F800, and #REGde at this column in
. #R$FA00.
N $8482 Draw one column at a time.
@ $8482 label=Draw_ShallowLine_Right_Loop
  $8482,$05 Add the slope, and jump to #R$84A0 if the line stays on the same
. row.
N $8487 The running total overflowed, so move one row down.
  $8487,$04 Jump to #R$862F if the line has gone off the bottom of the view.
  $848B,$0F Fetch the address of this row and column, and merge the pixel into
. the buffer.
  $849A,$03 Move on to the next column, and jump back to #R$8482 until they're
. all done.
N $849D Every column has been drawn.
  $849D,$03 Jump to #R$862F.
N $84A0 Draw directly to the right of the last pixel.
@ $84A0 label=Draw_ShallowLine_Right_DrawBeside
M $84A0,$0D Combine the new column with the same row, and merge the pixel into
. the buffer.
  $84A0,$02
  $84A2,$02,b$01 Keep only bits 5-7.
  $84A4,$09
  $84AD,$03 Move on to the next column, and jump back to #R$8482 until they're
. all done.
N $84B0 Every column has been drawn.
  $84B0,$03 Jump to #R$862F.
N $84B3 This is a shallow line going to the left. It works in the same way as
. #R$839D, but moves the other way across the view.
@ $84B3 label=Draw_ShallowLine_Left
  $84B3,$03 Fetch *#R$FE0C.
  $84B6,$01 Swap the two sizes over, so that the smaller one is divided.
  $84B7,$04 Jump to #R$84BF if either size needs more than one byte.
  $84BB,$04 Move the sizes to the high bytes, to keep as much accuracy as
. possible.
N $84BF Scale both sizes up until the top bit of one of them is set.
@ $84BF label=Draw_ShallowLine_Left_Scale_Loop
  $84BF,$02,b$01 Keep only bit 7.
  $84C1,$02 Jump to #R$84CF if either size is now as large as it can be.
  $84C3,$0C Double both sizes, and jump back to #R$84BF to check them again.
N $84CF Divide the height by the width, one bit at a time. The slope is built up
. in #REGh.
@ $84CF label=Draw_ShallowLine_Left_Divide
  $84CF,$03 Fetch the size to divide, and start with nothing in the result.
  $84D2,$05 Double the remainder, and bring in the next bit.
  $84D7,$03 Jump to #R$84DC if there isn't enough to subtract.
@ $84DA label=Draw_ShallowLine_Left_Divide_FirstBit_Subtract
  $84DA,$02 Subtract, and set this bit of the result.
@ $84DC label=Draw_ShallowLine_Left_Divide_SecondBit
  $84DC,$05 Double the remainder, and bring in the next bit.
  $84E1,$03 Jump to #R$84E6 if there isn't enough to subtract.
@ $84E4 label=Draw_ShallowLine_Left_Divide_SecondBit_Subtract
  $84E4,$02 Subtract, and set this bit of the result.
@ $84E6 label=Draw_ShallowLine_Left_Divide_ThirdBit
  $84E6,$05 Double the remainder, and bring in the next bit.
  $84EB,$03 Jump to #R$84F0 if there isn't enough to subtract.
@ $84EE label=Draw_ShallowLine_Left_Divide_ThirdBit_Subtract
  $84EE,$02 Subtract, and set this bit of the result.
@ $84F0 label=Draw_ShallowLine_Left_Divide_FourthBit
  $84F0,$05 Double the remainder, and bring in the next bit.
  $84F5,$03 Jump to #R$84FA if there isn't enough to subtract.
@ $84F8 label=Draw_ShallowLine_Left_Divide_FourthBit_Subtract
  $84F8,$02 Subtract, and set this bit of the result.
@ $84FA label=Draw_ShallowLine_Left_Divide_FifthBit
  $84FA,$05 Double the remainder, and bring in the next bit.
  $84FF,$03 Jump to #R$8504 if there isn't enough to subtract.
@ $8502 label=Draw_ShallowLine_Left_Divide_FifthBit_Subtract
  $8502,$02 Subtract, and set this bit of the result.
@ $8504 label=Draw_ShallowLine_Left_Divide_SixthBit
  $8504,$05 Double the remainder, and bring in the next bit.
  $8509,$03 Jump to #R$850E if there isn't enough to subtract.
@ $850C label=Draw_ShallowLine_Left_Divide_SixthBit_Subtract
  $850C,$02 Subtract, and set this bit of the result.
@ $850E label=Draw_ShallowLine_Left_Divide_SeventhBit
  $850E,$05 Double the remainder, and bring in the next bit.
  $8513,$03 Jump to #R$8518 if there isn't enough to subtract.
@ $8516 label=Draw_ShallowLine_Left_Divide_SeventhBit_Subtract
  $8516,$02 Subtract, and set this bit of the result.
@ $8518 label=Draw_ShallowLine_Left_Divide_EighthBit
  $8518,$05 Double the remainder, and bring in the next bit.
  $851D,$03 Jump to #R$8522 if there isn't enough to subtract.
@ $8520 label=Draw_ShallowLine_Left_Divide_EighthBit_Subtract
  $8520,$02 Subtract, and set this bit of the result.
N $8522 The slope is known, so work out how many columns to draw.
@ $8522 label=Draw_ShallowLine_Left_CountColumns
  $8522,$01 Fetch the last part of the slope.
  $8523,$11 Limit the count of columns to the left of the view.
@ $8534 label=Draw_ShallowLine_Left_Start
  $8534,$0D Fetch the first row, and start with nothing in the running total.
. #REGhl is negative until the line goes off the bottom of the view.
N $8541 Skip the part of the line which is outside of the view, two columns at a
. time.
@ $8541 label=Draw_ShallowLine_Left_Skip_Loop
  $8541,$06 Jump to #R$854F if this column is still to the right of the view.
  $8547,$06 Jump to #R$8555 if this row is still above the view.
  $854D,$02 Jump to #R$856E.
N $854F The column isn't in view yet, but the line may have already gone off the
. bottom.
@ $854F label=Draw_ShallowLine_Left_Skip_TestRow
  $854F,$06 Jump to #R$862F if the line has left the view.
N $8555 Move on by two columns, moving down whenever the running total
. overflows.
@ $8555 label=Draw_ShallowLine_Left_Skip_NextColumns
  $8555,$06 Add the slope for the first column.
@ $855B label=Draw_ShallowLine_Left_Skip_SecondColumn
  $855B,$05 Add the slope for the second column.
@ $8560 label=Draw_ShallowLine_Left_Skip_Count
  $8560,$0B Count both columns, and jump back to #R$8541 if there are still some
. left.
N $856B The line ran out before it reached the view.
  $856B,$03 Jump to #R$8630.
N $856E The column and the row are both in range, except that the row could be
. too far down.
@ $856E label=Draw_ShallowLine_Left_TestRow
  $856E,$03 Jump to #R$862F if the row is off the bottom of the view.
  $8571,$06 Jump to #R$8630 if there are no columns left.
  $8577,$1F Point #REGbc at this row in #R$F800, and #REGde at this column in
. #R$FC00.
N $8596 Draw one column at a time.
@ $8596 label=Draw_ShallowLine_Left_Loop
  $8596,$05 Add the slope, and jump to #R$85B4 if the line stays on the same
. row.
N $859B The running total overflowed, so move one row down.
  $859B,$04 Jump to #R$862F if the line has gone off the bottom of the view.
  $859F,$0F Fetch the address of this row and column, and merge the pixel into
. the buffer.
  $85AE,$03 Move on to the next column, and jump back to #R$8596 until they're
. all done.
N $85B1 Every column has been drawn.
  $85B1,$03 Jump to #R$862F.
N $85B4 Draw directly to the left of the last pixel.
@ $85B4 label=Draw_ShallowLine_Left_DrawBeside
M $85B4,$0D Combine the new column with the same row, and merge the pixel into
. the buffer.
  $85B4,$02
  $85B6,$02,b$01 Keep only bits 5-7.
  $85B8,$09
  $85C1,$03 Move on to the next column, and jump back to #R$8596 until they're
. all done.
N $85C4 Every column has been drawn.
  $85C4,$03 Jump to #R$862F.
N $85C7 This line is exactly vertical, so the column never changes.
@ $85C7 label=Draw_VerticalLine
  $85C7,$0C Jump to #R$8631 if the line is off either side of the view.
  $85D3,$03 Store the result at *#R$FE08.
  $85D6,$07 Jump to #R$85E3 if the line doesn't start above the view.
  $85DD,$06 Start from the top row of the view instead.
@ $85E3 label=Draw_VerticalLine_TestBottom
  $85E3,$0A Jump to #R$85F3 if the line doesn't finish below the view.
  $85ED,$06 Finish at the bottom row of the view instead.
@ $85F3 label=Draw_VerticalLine_CountRows
  $85F3,$10 Count the rows in #REGb, and jump to #R$8631 if there aren't any.
  $8603,$0E Fetch the column into #REGl and the pixel into #REGc.
  $8611,$0B Point #REGde at the first row in #R$F800.
N $861C Work down the line.
@ $861C label=Draw_VerticalLine_Loop
M $861C,$0B Combine the row's address with the column.
  $861C,$04
  $8620,$02,b$01 Keep only bits 0-4.
  $8622,$05
  $8627,$03 Merge the pixel into the buffer.
  $862A,$02 Move on to the next row, and jump back to #R$861C until they're all
. done.
N $862C The vertical line didn't use the shadow registers, so there's nothing to
. switch back.
  $862C,$03 Jump to #R$8631.
N $862F This line is finished with, so put both sets of registers back.
@ $862F label=Draw_Lines_SwitchRegisters
  $862F,$01 Switch to the shadow registers.
@ $8630 label=Draw_Lines_SwitchFlags
  $8630,$01 Exchange the #REGaf register with the shadow #REGaf register.
N $8631 See if there are any more lines in the list.
@ $8631 label=Draw_Lines_Next
  $8631,$0A Count this line, and jump back to #R$806B if there are any left.
  $863B,$04 Restore the real stack pointer.
  $863F,$01 Return.

u $8640
S $8640,$20

c $8660 Project Points
@ $8660 label=Project_Points
D $8660 Works out where the points of a model appear on the screen, by dividing
. their positions by how far away they are. The first four points mark out the
. area which the model covers, and the rest are only projected if this can be
. seen.
R $8660 A Number of points, not counting the first four
R $8660 O:C #N$00 if the model can be seen, #N$01 if it's too close or behind the player, #N$02 if it's off to one side
  $8660,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $8664,$03 Store the result at *#R$FE40.
  $8667,$04 Point #REGsp at the end of the list of horizontal screen positions,
. as this is filled in by pushing.
  $866B,$01 Switch to the shadow registers.
  $866C,$03 Point #REGhl' at the horizontal positions.
  $866F,$04 Point #REGde' at the distances.
  $8673,$02 Start with the first four points. The top bit marks that this is the
. first pass.
  $8675,$01 Switch to the shadow registers.
N $8676 Fetch the distance of the next point.
@ $8676 label=Project_Points_NextPoint
  $8676,$01 Switch to the shadow registers.
N $8677 The later points come straight here, as the right registers are already
. in use.
@ $8677 label=Project_Points_Loop
  $8677,$05 Fetch the distance, with the high byte in #REGa.
  $867C,$05 Jump to #R$8688 if the high byte is between #N$01 and #N$80.
N $8681 Part of the model is behind the player, or is too close to draw.
  $8681,$02 Report that it can't be drawn.
  $8683,$04 Restore the real stack pointer.
  $8687,$01 Return.
N $8688 The horizontal position is divided by the distance. Dividing by a
. quarter of the distance makes the result four times bigger.
@ $8688 label=Project_Points_Horizontal
  $8688,$0C Set #REGb to the distance divided by #N($40), rounded.
  $8694,$0B Fetch the horizontal position into #REGhl, keeping a copy of its
. high byte for the sign.
  $869F,$0A Make the position positive.
@ $86A9 label=Project_Points_Horizontal_TestRange
  $86A9,$07 Jump to #R$86C3 if the position isn't too far to one side to work
. with.
N $86B0 The model is a long way off to one side.
  $86B0,$02 Report that it can't be seen.
  $86B2,$04 Store the position in the list at *#R$FE5A.
  $86B6,$04 Restore the real stack pointer.
  $86BA,$01 Return.
N $86BB Nothing jumps here. It looks like it was meant to carry on after the
. return above.
  $86BB,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $86BF,$04 Restore the position in the list of screen positions.
N $86C3 Divide the position by the distance, one bit at a time.
@ $86C3 label=Project_Points_Horizontal_Divide
  $86C3,$09 Multiply the position by #N$08.
  $86CC,$05 Double the remainder, and bring in the next bit.
  $86D1,$03 Jump to #R$86D6 if there isn't enough to subtract.
@ $86D4 label=Project_Points_Horizontal_Divide_FirstBit_Subtract
  $86D4,$02 Subtract, and set this bit of the result.
@ $86D6 label=Project_Points_Horizontal_Divide_SecondBit
  $86D6,$05 Double the remainder, and bring in the next bit.
  $86DB,$03 Jump to #R$86E0 if there isn't enough to subtract.
@ $86DE label=Project_Points_Horizontal_Divide_SecondBit_Subtract
  $86DE,$02 Subtract, and set this bit of the result.
@ $86E0 label=Project_Points_Horizontal_Divide_ThirdBit
  $86E0,$05 Double the remainder, and bring in the next bit.
  $86E5,$03 Jump to #R$86EA if there isn't enough to subtract.
@ $86E8 label=Project_Points_Horizontal_Divide_ThirdBit_Subtract
  $86E8,$02 Subtract, and set this bit of the result.
@ $86EA label=Project_Points_Horizontal_Divide_FourthBit
  $86EA,$05 Double the remainder, and bring in the next bit.
  $86EF,$03 Jump to #R$86F4 if there isn't enough to subtract.
@ $86F2 label=Project_Points_Horizontal_Divide_FourthBit_Subtract
  $86F2,$02 Subtract, and set this bit of the result.
@ $86F4 label=Project_Points_Horizontal_Divide_FifthBit
  $86F4,$05 Double the remainder, and bring in the next bit.
  $86F9,$03 Jump to #R$86FE if there isn't enough to subtract.
@ $86FC label=Project_Points_Horizontal_Divide_FifthBit_Subtract
  $86FC,$02 Subtract, and set this bit of the result.
@ $86FE label=Project_Points_Horizontal_Divide_SixthBit
  $86FE,$05 Double the remainder, and bring in the next bit.
  $8703,$03 Jump to #R$8708 if there isn't enough to subtract.
@ $8706 label=Project_Points_Horizontal_Divide_SixthBit_Subtract
  $8706,$02 Subtract, and set this bit of the result.
@ $8708 label=Project_Points_Horizontal_Divide_SeventhBit
  $8708,$05 Double the remainder, and bring in the next bit.
  $870D,$03 Jump to #R$8712 if there isn't enough to subtract.
@ $8710 label=Project_Points_Horizontal_Divide_SeventhBit_Subtract
  $8710,$02 Subtract, and set this bit of the result.
N $8712 The high byte of the result is done, so move on to the low byte.
@ $8712 label=Project_Points_Horizontal_Divide_EighthBit
  $8712,$05 Double the remainder, and bring in the next bit.
  $8717,$03 Jump to #R$871C if there isn't enough to subtract.
@ $871A label=Project_Points_Horizontal_Divide_EighthBit_Subtract
  $871A,$02 Subtract, and set this bit of the result.
@ $871C label=Project_Points_Horizontal_Divide_NinthBit
  $871C,$05 Double the remainder, and bring in the next bit.
  $8721,$03 Jump to #R$8726 if there isn't enough to subtract.
@ $8724 label=Project_Points_Horizontal_Divide_NinthBit_Subtract
  $8724,$02 Subtract, and set this bit of the result.
@ $8726 label=Project_Points_Horizontal_Divide_TenthBit
  $8726,$05 Double the remainder, and bring in the next bit.
  $872B,$03 Jump to #R$8730 if there isn't enough to subtract.
@ $872E label=Project_Points_Horizontal_Divide_TenthBit_Subtract
  $872E,$02 Subtract, and set this bit of the result.
@ $8730 label=Project_Points_Horizontal_Divide_EleventhBit
  $8730,$05 Double the remainder, and bring in the next bit.
  $8735,$03 Jump to #R$873A if there isn't enough to subtract.
@ $8738 label=Project_Points_Horizontal_Divide_EleventhBit_Subtract
  $8738,$02 Subtract, and set this bit of the result.
@ $873A label=Project_Points_Horizontal_Divide_TwelfthBit
  $873A,$05 Double the remainder, and bring in the next bit.
  $873F,$03 Jump to #R$8744 if there isn't enough to subtract.
@ $8742 label=Project_Points_Horizontal_Divide_TwelfthBit_Subtract
  $8742,$02 Subtract, and set this bit of the result.
@ $8744 label=Project_Points_Horizontal_Divide_ThirteenthBit
  $8744,$05 Double the remainder, and bring in the next bit.
  $8749,$03 Jump to #R$874E if there isn't enough to subtract.
@ $874C label=Project_Points_Horizontal_Divide_ThirteenthBit_Subtract
  $874C,$02 Subtract, and set this bit of the result.
@ $874E label=Project_Points_Horizontal_Divide_FourteenthBit
  $874E,$05 Double the remainder, and bring in the next bit.
  $8753,$03 Jump to #R$8758 if there isn't enough to subtract.
@ $8756 label=Project_Points_Horizontal_Divide_FourteenthBit_Subtract
  $8756,$02 Subtract, and set this bit of the result.
@ $8758 label=Project_Points_Horizontal_Divide_FifteenthBit
  $8758,$05 Double the remainder, and bring in the next bit.
  $875D,$03 Jump to #R$8762 if there isn't enough to subtract.
@ $8760 label=Project_Points_Horizontal_Divide_FifteenthBit_Subtract
  $8760,$02 Subtract, and set this bit of the result.
@ $8762 label=Project_Points_Horizontal_RestoreSign
  $8762,$0B Put the sign back.
@ $876D label=Project_Points_Horizontal_Store
  $876D,$05 Store the screen position, and count this point.
  $8772,$06 Jump to #R$877B on the first pass, or back to #R$8677 if there are
. more points.
N $8778 Every point has a horizontal position.
  $8778,$03 Jump to #R$87E1.
N $877B On the first pass, keep track of the left and right edges of the model.
@ $877B label=Project_Points_FindEdges
  $877B,$02,b$01 Keep only bits 0-6.
  $877D,$01 Switch to the shadow registers.
  $877E,$04 Jump to #R$878B unless this is the first of the four points.
  $8782,$06 The first point is both the left edge and the right edge so far.
  $8788,$03 Jump to #R$8676.
N $878B Compare this point with the edges found so far.
@ $878B label=Project_Points_FindEdges_Right
  $878B,$09 Jump to #R$879F if this point isn't further right than the right
. edge.
  $8794,$04 This is the new right edge.
  $8798,$04 Jump back to #R$8676 if some of the four points are left.
  $879C,$03 Jump to #R$87AF.
N $879F The point could be further left instead.
@ $879F label=Project_Points_FindEdges_Left
  $879F,$08 Jump to #R$87AB if this point isn't further left than the left edge.
  $87A7,$04 This is the new left edge.
@ $87AB label=Project_Points_FindEdges_Next
  $87AB,$04 Jump back to #R$8676 if some of the four points are left.
N $87AF The edges are known, so check whether any of the model is on the screen.
@ $87AF label=Project_Points_TestVisible
  $87AF,$0B Jump to #R$87CE if the left edge is off the right of the screen.
  $87BA,$08 Jump to #R$87CE if the right edge is off the left of the screen.
  $87C2,$09 Jump back to #R$8677 to project the remaining points, if there are
. any.
N $87CB The first four points were the whole model.
  $87CB,$03 Jump to #R$87E1.
N $87CE None of the model is on the screen.
@ $87CE label=Project_Points_NotVisible
  $87CE,$02 Report that it can't be seen.
  $87D0,$04 Store the position in the list at *#R$FE5A.
  $87D4,$04 Restore the real stack pointer.
  $87D8,$01 Return.
N $87D9 Nothing jumps here either.
  $87D9,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $87DD,$04 Restore the position in the list of screen positions.
N $87E1 Now the vertical positions. These are divided by the same distances, but
. there's no need to check the edges again.
@ $87E1 label=Project_Points_Vertical
  $87E1,$04 Remember where the horizontal positions ended up.
  $87E5,$04 Point #REGsp at the end of the list of vertical screen positions.
  $87E9,$05 Include the first four points in the count.
  $87EE,$04 Point #REGde at the distances.
  $87F2,$03 Point #REGhl at the vertical positions.
  $87F5,$01 Set the counter to the number of points.
N $87F6 Fetch the distance of the next point.
@ $87F6 label=Project_Points_Vertical_Loop
  $87F6,$12 Set #REGb to the distance divided by #N($40), rounded.
  $8808,$0A Fetch the vertical position into #REGhl, keeping a copy of its high
. byte for the sign.
  $8812,$0A Make the position positive.
N $881C Divide the position by the distance, one bit at a time.
@ $881C label=Project_Points_Vertical_Divide
  $881C,$0B Multiply the position by #N$08.
  $8827,$05 Double the remainder, and bring in the next bit.
  $882C,$03 Jump to #R$8831 if there isn't enough to subtract.
@ $882F label=Project_Points_Vertical_Divide_FirstBit_Subtract
  $882F,$02 Subtract, and set this bit of the result.
@ $8831 label=Project_Points_Vertical_Divide_SecondBit
  $8831,$05 Double the remainder, and bring in the next bit.
  $8836,$03 Jump to #R$883B if there isn't enough to subtract.
@ $8839 label=Project_Points_Vertical_Divide_SecondBit_Subtract
  $8839,$02 Subtract, and set this bit of the result.
@ $883B label=Project_Points_Vertical_Divide_ThirdBit
  $883B,$05 Double the remainder, and bring in the next bit.
  $8840,$03 Jump to #R$8845 if there isn't enough to subtract.
@ $8843 label=Project_Points_Vertical_Divide_ThirdBit_Subtract
  $8843,$02 Subtract, and set this bit of the result.
@ $8845 label=Project_Points_Vertical_Divide_FourthBit
  $8845,$05 Double the remainder, and bring in the next bit.
  $884A,$03 Jump to #R$884F if there isn't enough to subtract.
@ $884D label=Project_Points_Vertical_Divide_FourthBit_Subtract
  $884D,$02 Subtract, and set this bit of the result.
@ $884F label=Project_Points_Vertical_Divide_FifthBit
  $884F,$05 Double the remainder, and bring in the next bit.
  $8854,$03 Jump to #R$8859 if there isn't enough to subtract.
@ $8857 label=Project_Points_Vertical_Divide_FifthBit_Subtract
  $8857,$02 Subtract, and set this bit of the result.
@ $8859 label=Project_Points_Vertical_Divide_SixthBit
  $8859,$05 Double the remainder, and bring in the next bit.
  $885E,$03 Jump to #R$8863 if there isn't enough to subtract.
@ $8861 label=Project_Points_Vertical_Divide_SixthBit_Subtract
  $8861,$02 Subtract, and set this bit of the result.
@ $8863 label=Project_Points_Vertical_Divide_SeventhBit
  $8863,$05 Double the remainder, and bring in the next bit.
  $8868,$03 Jump to #R$886D if there isn't enough to subtract.
@ $886B label=Project_Points_Vertical_Divide_SeventhBit_Subtract
  $886B,$02 Subtract, and set this bit of the result.
N $886D The high byte of the result is done, so move on to the low byte.
@ $886D label=Project_Points_Vertical_Divide_EighthBit
  $886D,$05 Double the remainder, and bring in the next bit.
  $8872,$03 Jump to #R$8877 if there isn't enough to subtract.
@ $8875 label=Project_Points_Vertical_Divide_EighthBit_Subtract
  $8875,$02 Subtract, and set this bit of the result.
@ $8877 label=Project_Points_Vertical_Divide_NinthBit
  $8877,$05 Double the remainder, and bring in the next bit.
  $887C,$03 Jump to #R$8881 if there isn't enough to subtract.
@ $887F label=Project_Points_Vertical_Divide_NinthBit_Subtract
  $887F,$02 Subtract, and set this bit of the result.
@ $8881 label=Project_Points_Vertical_Divide_TenthBit
  $8881,$05 Double the remainder, and bring in the next bit.
  $8886,$03 Jump to #R$888B if there isn't enough to subtract.
@ $8889 label=Project_Points_Vertical_Divide_TenthBit_Subtract
  $8889,$02 Subtract, and set this bit of the result.
@ $888B label=Project_Points_Vertical_Divide_EleventhBit
  $888B,$05 Double the remainder, and bring in the next bit.
  $8890,$03 Jump to #R$8895 if there isn't enough to subtract.
@ $8893 label=Project_Points_Vertical_Divide_EleventhBit_Subtract
  $8893,$02 Subtract, and set this bit of the result.
@ $8895 label=Project_Points_Vertical_Divide_TwelfthBit
  $8895,$05 Double the remainder, and bring in the next bit.
  $889A,$03 Jump to #R$889F if there isn't enough to subtract.
@ $889D label=Project_Points_Vertical_Divide_TwelfthBit_Subtract
  $889D,$02 Subtract, and set this bit of the result.
@ $889F label=Project_Points_Vertical_Divide_ThirteenthBit
  $889F,$05 Double the remainder, and bring in the next bit.
  $88A4,$03 Jump to #R$88A9 if there isn't enough to subtract.
@ $88A7 label=Project_Points_Vertical_Divide_ThirteenthBit_Subtract
  $88A7,$02 Subtract, and set this bit of the result.
@ $88A9 label=Project_Points_Vertical_Divide_FourteenthBit
  $88A9,$05 Double the remainder, and bring in the next bit.
  $88AE,$03 Jump to #R$88B3 if there isn't enough to subtract.
@ $88B1 label=Project_Points_Vertical_Divide_FourteenthBit_Subtract
  $88B1,$02 Subtract, and set this bit of the result.
@ $88B3 label=Project_Points_Vertical_Divide_FifteenthBit
  $88B3,$05 Double the remainder, and bring in the next bit.
  $88B8,$03 Jump to #R$88BD if there isn't enough to subtract.
@ $88BB label=Project_Points_Vertical_Divide_FifteenthBit_Subtract
  $88BB,$02 Subtract, and set this bit of the result.
@ $88BD label=Project_Points_Vertical_RestoreSign
  $88BD,$0B Put the sign back.
@ $88C8 label=Project_Points_Vertical_Store
  $88C8,$06 Store the screen position, and jump back to #R$87F6 until every
. point is done.
  $88CE,$04 Remember where the vertical positions ended up.
  $88D2,$04 Restore the real stack pointer.
  $88D6,$02 Report that the model can be seen.
  $88D8,$01 Return.

u $88D9
S $88D9,$11

c $88EA Rotate Points
@ $88EA label=Rotate_Points
D $88EA Turns the points of a model to face the right way, and then moves them
. to where the object is. The results are pushed onto the lists at *#R$FE32 and
. *#R$FE36, so they end up in the opposite order.
R $88EA A Number of points
R $88EA L Direction the object is facing
  $88EA,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $88EE,$03 Keep the number of points at *#R$FE4E.
  $88F1,$04 Each entry in the table is four bytes long.
  $88F5,$01 Switch to the shadow registers.
  $88F6,$01 Set the counter to the number of points.
  $88F7,$04 Point #REGde' at the model's first list of positions.
  $88FB,$02 Assume that the cosine is positive.
  $88FD,$01 Switch to the shadow registers.
  $88FE,$05 Send *#R$FE74 to the speaker, which buzzes while the enemy is on
. the radar's sweep.
N $8903 Look up the cosine and the sine of the direction.
M $8903,$06 Point #REGhl at the entry for this direction in #R$7C00.
  $8903,$03
  $8906,$02,b$01 Set bits 2-6.
  $8908,$01
N $8909 Everything is worked out relative to the object, so its own position is
. the starting point for every result.
  $8909,$04 Fetch the object's sideways position.
  $890D,$04 Point #REGsp at the end of the list of sideways positions.
  $8911,$04 Fetch the cosine into #REGbc.
  $8915,$03 Remember where the sine is.
  $8918,$04 Jump to #R$8920 if the cosine is negative.
  $891C,$01 Switch to the shadow registers.
  $891D,$03 Jump to #R$8925.
N $8920 The sign is kept separately from the number.
@ $8920 label=Rotate_Points_RemoveSign
  $8920,$05 Remove the sign from the cosine, and keep it in #REGc'.
N $8925 First, multiply each position in the first list by the cosine. This is
. done by adding and halving, one bit at a time.
@ $8925 label=Rotate_Points_FirstCosine
  $8925,$06 Fetch the next position.
  $892B,$01 Switch to the shadow registers.
  $892C,$03 Start with nothing in the total.
N $892F Go through the bits of the position from the lowest to the highest. Each
. one adds the cosine if it's set, and then the total is halved.
  $892F,$03 Jump to #R$8933 if this bit isn't set.
  $8932,$01 Add the fraction to the total.
@ $8933 label=Rotate_Points_FirstCosine_FirstBit_Halve
  $8933,$04 Halve the total.
  $8937,$03 Jump to #R$893B if this bit isn't set.
  $893A,$01 Add the fraction to the total.
@ $893B label=Rotate_Points_FirstCosine_SecondBit_Halve
  $893B,$04 Halve the total.
  $893F,$03 Jump to #R$8943 if this bit isn't set.
  $8942,$01 Add the fraction to the total.
@ $8943 label=Rotate_Points_FirstCosine_ThirdBit_Halve
  $8943,$04 Halve the total.
  $8947,$03 Jump to #R$894B if this bit isn't set.
  $894A,$01 Add the fraction to the total.
@ $894B label=Rotate_Points_FirstCosine_FourthBit_Halve
  $894B,$04 Halve the total.
  $894F,$03 Jump to #R$8953 if this bit isn't set.
  $8952,$01 Add the fraction to the total.
@ $8953 label=Rotate_Points_FirstCosine_FifthBit_Halve
  $8953,$04 Halve the total.
  $8957,$03 Jump to #R$895B if this bit isn't set.
  $895A,$01 Add the fraction to the total.
@ $895B label=Rotate_Points_FirstCosine_SixthBit_Halve
  $895B,$04 Halve the total.
  $895F,$03 Jump to #R$8963 if this bit isn't set.
  $8962,$01 Add the fraction to the total.
@ $8963 label=Rotate_Points_FirstCosine_SeventhBit_Halve
  $8963,$04 Halve the total.
  $8967,$03 Jump to #R$896B if this bit isn't set.
  $896A,$01 Add the fraction to the total.
@ $896B label=Rotate_Points_FirstCosine_EighthBit_Halve
  $896B,$04 Halve the total.
  $896F,$01 Exchange the #REGaf register with the shadow #REGaf register.
  $8970,$03 Jump to #R$8974 if this bit isn't set.
  $8973,$01 Add the fraction to the total.
@ $8974 label=Rotate_Points_FirstCosine_NinthBit_Halve
  $8974,$04 Halve the total.
  $8978,$03 Jump to #R$897C if this bit isn't set.
  $897B,$01 Add the fraction to the total.
@ $897C label=Rotate_Points_FirstCosine_TenthBit_Halve
  $897C,$04 Halve the total.
  $8980,$03 Jump to #R$8984 if this bit isn't set.
  $8983,$01 Add the fraction to the total.
@ $8984 label=Rotate_Points_FirstCosine_EleventhBit_Halve
  $8984,$04 Halve the total.
  $8988,$03 Jump to #R$898C if this bit isn't set.
  $898B,$01 Add the fraction to the total.
@ $898C label=Rotate_Points_FirstCosine_TwelfthBit_Halve
  $898C,$04 Halve the total.
  $8990,$03 Jump to #R$8994 if this bit isn't set.
  $8993,$01 Add the fraction to the total.
@ $8994 label=Rotate_Points_FirstCosine_ThirteenthBit_Halve
  $8994,$04 Halve the total.
  $8998,$03 Jump to #R$899C if this bit isn't set.
  $899B,$01 Add the fraction to the total.
@ $899C label=Rotate_Points_FirstCosine_FourteenthBit_Halve
  $899C,$04 Halve the total.
  $89A0,$03 Jump to #R$89A4 if this bit isn't set.
  $89A3,$01 Add the fraction to the total.
@ $89A4 label=Rotate_Points_FirstCosine_FifteenthBit_Halve
  $89A4,$04 Halve the total.
N $89A8 The size of the result is ready. It's negative if the signs of the
. position and the cosine are different.
  $89A8,$07 Jump to #R$89BD if the result is positive.
  $89AF,$06 Subtract the result from the object's sideways position, and store
. it.
  $89B5,$01 Switch to the shadow registers.
  $89B6,$04 Move on to the next point, and jump back to #R$8925 until they're
. all done.
N $89BA That was the last of the points.
  $89BA,$03 Jump to #R$89C4.
N $89BD The result is positive.
@ $89BD label=Rotate_Points_FirstCosine_Positive
  $89BD,$02 Add the result to the object's sideways position, and store it.
  $89BF,$01 Switch to the shadow registers.
  $89C0,$04 Move on to the next point, and jump back to #R$8925 until they're
. all done.
N $89C4 Next, multiply each position in the second list by the cosine, to give
. the distance.
@ $89C4 label=Rotate_Points_StartSecondCosine
  $89C4,$04 Set the counter to the number of points again.
  $89C8,$04 Point #REGde' at the model's second list of positions.
  $89CC,$01 Switch to the shadow registers.
  $89CD,$04 Point #REGsp at the end of the list of distances.
  $89D1,$04 Fetch the object's distance.
  $89D5,$01 Switch to the shadow registers.
N $89D6 Fetch the next position in the second list.
@ $89D6 label=Rotate_Points_SecondCosine
  $89D6,$03 Fetch the low byte of the next position.
  $89D9,$03 Set the border to #INK$00.
  $89DC,$03 Fetch the high byte of the next position.
  $89DF,$04 Start with nothing in the total.
N $89E3 Multiply it by the cosine, one bit at a time.
  $89E3,$03 Jump to #R$89E7 if this bit isn't set.
  $89E6,$01 Add the fraction to the total.
@ $89E7 label=Rotate_Points_SecondCosine_FirstBit_Halve
  $89E7,$04 Halve the total.
  $89EB,$03 Jump to #R$89EF if this bit isn't set.
  $89EE,$01 Add the fraction to the total.
@ $89EF label=Rotate_Points_SecondCosine_SecondBit_Halve
  $89EF,$04 Halve the total.
  $89F3,$03 Jump to #R$89F7 if this bit isn't set.
  $89F6,$01 Add the fraction to the total.
@ $89F7 label=Rotate_Points_SecondCosine_ThirdBit_Halve
  $89F7,$04 Halve the total.
  $89FB,$03 Jump to #R$89FF if this bit isn't set.
  $89FE,$01 Add the fraction to the total.
@ $89FF label=Rotate_Points_SecondCosine_FourthBit_Halve
  $89FF,$04 Halve the total.
  $8A03,$03 Jump to #R$8A07 if this bit isn't set.
  $8A06,$01 Add the fraction to the total.
@ $8A07 label=Rotate_Points_SecondCosine_FifthBit_Halve
  $8A07,$04 Halve the total.
  $8A0B,$03 Jump to #R$8A0F if this bit isn't set.
  $8A0E,$01 Add the fraction to the total.
@ $8A0F label=Rotate_Points_SecondCosine_SixthBit_Halve
  $8A0F,$04 Halve the total.
  $8A13,$03 Jump to #R$8A17 if this bit isn't set.
  $8A16,$01 Add the fraction to the total.
@ $8A17 label=Rotate_Points_SecondCosine_SeventhBit_Halve
  $8A17,$04 Halve the total.
  $8A1B,$03 Jump to #R$8A1F if this bit isn't set.
  $8A1E,$01 Add the fraction to the total.
@ $8A1F label=Rotate_Points_SecondCosine_EighthBit_Halve
  $8A1F,$04 Halve the total.
  $8A23,$01 Exchange the #REGaf register with the shadow #REGaf register.
  $8A24,$03 Jump to #R$8A28 if this bit isn't set.
  $8A27,$01 Add the fraction to the total.
@ $8A28 label=Rotate_Points_SecondCosine_NinthBit_Halve
  $8A28,$04 Halve the total.
  $8A2C,$03 Jump to #R$8A30 if this bit isn't set.
  $8A2F,$01 Add the fraction to the total.
@ $8A30 label=Rotate_Points_SecondCosine_TenthBit_Halve
  $8A30,$04 Halve the total.
  $8A34,$03 Jump to #R$8A38 if this bit isn't set.
  $8A37,$01 Add the fraction to the total.
@ $8A38 label=Rotate_Points_SecondCosine_EleventhBit_Halve
  $8A38,$04 Halve the total.
  $8A3C,$03 Jump to #R$8A40 if this bit isn't set.
  $8A3F,$01 Add the fraction to the total.
@ $8A40 label=Rotate_Points_SecondCosine_TwelfthBit_Halve
  $8A40,$04 Halve the total.
  $8A44,$03 Jump to #R$8A48 if this bit isn't set.
  $8A47,$01 Add the fraction to the total.
@ $8A48 label=Rotate_Points_SecondCosine_ThirteenthBit_Halve
  $8A48,$04 Halve the total.
  $8A4C,$03 Jump to #R$8A50 if this bit isn't set.
  $8A4F,$01 Add the fraction to the total.
@ $8A50 label=Rotate_Points_SecondCosine_FourteenthBit_Halve
  $8A50,$04 Halve the total.
  $8A54,$03 Jump to #R$8A58 if this bit isn't set.
  $8A57,$01 Add the fraction to the total.
@ $8A58 label=Rotate_Points_SecondCosine_FifteenthBit_Halve
  $8A58,$04 Halve the total.
N $8A5C Compare the two signs again.
  $8A5C,$07 Jump to #R$8A71 if the result is positive.
  $8A63,$06 Subtract the result from the object's distance, and store it.
  $8A69,$01 Switch to the shadow registers.
  $8A6A,$04 Move on to the next point, and jump back to #R$89D6 until they're
. all done.
N $8A6E That was the last of the points.
  $8A6E,$03 Jump to #R$8A78.
N $8A71 The result is positive.
@ $8A71 label=Rotate_Points_SecondCosine_Positive
  $8A71,$02 Add the result to the object's distance, and store it.
  $8A73,$01 Switch to the shadow registers.
  $8A74,$04 Move on to the next point, and jump back to #R$89D6 until they're
. all done.
N $8A78 Now for the sine. Multiply each position in the second list by it, and
. add this to the sideways position worked out earlier.
@ $8A78 label=Rotate_Points_StartSecondSine
  $8A78,$04 Point #REGde' at the model's second list of positions.
  $8A7C,$04 Set the counter to the number of points again.
  $8A80,$01 Switch to the shadow registers.
  $8A81,$06 Fetch the sine into #REGbc.
M $8A87,$04 Keep the sign in #REGd.
  $8A87,$01
  $8A88,$02,b$01 Keep only bit 7.
  $8A8A,$01
  $8A8B,$04 Point #REGsp back at the first of the results.
  $8A8F,$02 Remove the sign from the sine.
  $8A91,$01 Switch to the shadow registers.
N $8A92 Fetch the next position in the second list.
@ $8A92 label=Rotate_Points_SecondSine
  $8A92,$03 Fetch the low byte of the next position.
  $8A95,$05 Send *#R$FE74 to the speaker, which buzzes while the enemy is on
. the radar's sweep.
  $8A9A,$03 Fetch the high byte of the next position.
  $8A9D,$04 Start with nothing in the total.
N $8AA1 Multiply it by the sine, one bit at a time.
  $8AA1,$03 Jump to #R$8AA5 if this bit isn't set.
  $8AA4,$01 Add the fraction to the total.
@ $8AA5 label=Rotate_Points_SecondSine_FirstBit_Halve
  $8AA5,$04 Halve the total.
  $8AA9,$03 Jump to #R$8AAD if this bit isn't set.
  $8AAC,$01 Add the fraction to the total.
@ $8AAD label=Rotate_Points_SecondSine_SecondBit_Halve
  $8AAD,$04 Halve the total.
  $8AB1,$03 Jump to #R$8AB5 if this bit isn't set.
  $8AB4,$01 Add the fraction to the total.
@ $8AB5 label=Rotate_Points_SecondSine_ThirdBit_Halve
  $8AB5,$04 Halve the total.
  $8AB9,$03 Jump to #R$8ABD if this bit isn't set.
  $8ABC,$01 Add the fraction to the total.
@ $8ABD label=Rotate_Points_SecondSine_FourthBit_Halve
  $8ABD,$04 Halve the total.
  $8AC1,$03 Jump to #R$8AC5 if this bit isn't set.
  $8AC4,$01 Add the fraction to the total.
@ $8AC5 label=Rotate_Points_SecondSine_FifthBit_Halve
  $8AC5,$04 Halve the total.
  $8AC9,$03 Jump to #R$8ACD if this bit isn't set.
  $8ACC,$01 Add the fraction to the total.
@ $8ACD label=Rotate_Points_SecondSine_SixthBit_Halve
  $8ACD,$04 Halve the total.
  $8AD1,$03 Jump to #R$8AD5 if this bit isn't set.
  $8AD4,$01 Add the fraction to the total.
@ $8AD5 label=Rotate_Points_SecondSine_SeventhBit_Halve
  $8AD5,$04 Halve the total.
  $8AD9,$03 Jump to #R$8ADD if this bit isn't set.
  $8ADC,$01 Add the fraction to the total.
@ $8ADD label=Rotate_Points_SecondSine_EighthBit_Halve
  $8ADD,$04 Halve the total.
  $8AE1,$01 Exchange the #REGaf register with the shadow #REGaf register.
  $8AE2,$03 Jump to #R$8AE6 if this bit isn't set.
  $8AE5,$01 Add the fraction to the total.
@ $8AE6 label=Rotate_Points_SecondSine_NinthBit_Halve
  $8AE6,$04 Halve the total.
  $8AEA,$03 Jump to #R$8AEE if this bit isn't set.
  $8AED,$01 Add the fraction to the total.
@ $8AEE label=Rotate_Points_SecondSine_TenthBit_Halve
  $8AEE,$04 Halve the total.
  $8AF2,$03 Jump to #R$8AF6 if this bit isn't set.
  $8AF5,$01 Add the fraction to the total.
@ $8AF6 label=Rotate_Points_SecondSine_EleventhBit_Halve
  $8AF6,$04 Halve the total.
  $8AFA,$03 Jump to #R$8AFE if this bit isn't set.
  $8AFD,$01 Add the fraction to the total.
@ $8AFE label=Rotate_Points_SecondSine_TwelfthBit_Halve
  $8AFE,$04 Halve the total.
  $8B02,$03 Jump to #R$8B06 if this bit isn't set.
  $8B05,$01 Add the fraction to the total.
@ $8B06 label=Rotate_Points_SecondSine_ThirteenthBit_Halve
  $8B06,$04 Halve the total.
  $8B0A,$03 Jump to #R$8B0E if this bit isn't set.
  $8B0D,$01 Add the fraction to the total.
@ $8B0E label=Rotate_Points_SecondSine_FourteenthBit_Halve
  $8B0E,$04 Halve the total.
  $8B12,$03 Jump to #R$8B16 if this bit isn't set.
  $8B15,$01 Add the fraction to the total.
@ $8B16 label=Rotate_Points_SecondSine_FifteenthBit_Halve
  $8B16,$04 Halve the total.
N $8B1A This part is combined with the result from the first pass, instead of
. being stored as a new one.
  $8B1A,$03 Move to the next result.
  $8B1D,$04 Jump to #R$8B30 if this part should be added.
  $8B21,$07 Subtract it from the result.
  $8B28,$01 Switch to the shadow registers.
  $8B29,$04 Move on to the next point, and jump back to #R$8A92 until they're
. all done.
N $8B2D That was the last of the points.
  $8B2D,$03 Jump to #R$8B3A.
N $8B30 The two signs match.
@ $8B30 label=Rotate_Points_SecondSine_Add
  $8B30,$05 Add it to the result.
  $8B35,$01 Switch to the shadow registers.
  $8B36,$04 Move on to the next point, and jump back to #R$8A92 until they're
. all done.
N $8B3A Lastly, multiply each position in the first list by the sine, and take
. this away from the distance.
@ $8B3A label=Rotate_Points_StartFirstSine
  $8B3A,$04 Remember where the sideways results ended up.
  $8B3E,$04 Set the counter to the number of points again.
  $8B42,$04 Point #REGsp back at the first of the distances.
  $8B46,$04 Point #REGde' at the model's first list of positions.
  $8B4A,$01 Switch to the shadow registers.
  $8B4B,$03 Swap the sign over, as this part is subtracted.
  $8B4E,$01 Switch to the shadow registers.
N $8B4F Fetch the next position in the first list.
@ $8B4F label=Rotate_Points_FirstSine
  $8B4F,$03 Fetch the low byte of the next position.
  $8B52,$03 Set the border to #INK$00.
  $8B55,$03 Fetch the high byte of the next position.
  $8B58,$04 Start with nothing in the total.
N $8B5C Multiply it by the sine, one bit at a time.
  $8B5C,$03 Jump to #R$8B60 if this bit isn't set.
  $8B5F,$01 Add the fraction to the total.
@ $8B60 label=Rotate_Points_FirstSine_FirstBit_Halve
  $8B60,$04 Halve the total.
  $8B64,$03 Jump to #R$8B68 if this bit isn't set.
  $8B67,$01 Add the fraction to the total.
@ $8B68 label=Rotate_Points_FirstSine_SecondBit_Halve
  $8B68,$04 Halve the total.
  $8B6C,$03 Jump to #R$8B70 if this bit isn't set.
  $8B6F,$01 Add the fraction to the total.
@ $8B70 label=Rotate_Points_FirstSine_ThirdBit_Halve
  $8B70,$04 Halve the total.
  $8B74,$03 Jump to #R$8B78 if this bit isn't set.
  $8B77,$01 Add the fraction to the total.
@ $8B78 label=Rotate_Points_FirstSine_FourthBit_Halve
  $8B78,$04 Halve the total.
  $8B7C,$03 Jump to #R$8B80 if this bit isn't set.
  $8B7F,$01 Add the fraction to the total.
@ $8B80 label=Rotate_Points_FirstSine_FifthBit_Halve
  $8B80,$04 Halve the total.
  $8B84,$03 Jump to #R$8B88 if this bit isn't set.
  $8B87,$01 Add the fraction to the total.
@ $8B88 label=Rotate_Points_FirstSine_SixthBit_Halve
  $8B88,$04 Halve the total.
  $8B8C,$03 Jump to #R$8B90 if this bit isn't set.
  $8B8F,$01 Add the fraction to the total.
@ $8B90 label=Rotate_Points_FirstSine_SeventhBit_Halve
  $8B90,$04 Halve the total.
  $8B94,$03 Jump to #R$8B98 if this bit isn't set.
  $8B97,$01 Add the fraction to the total.
@ $8B98 label=Rotate_Points_FirstSine_EighthBit_Halve
  $8B98,$04 Halve the total.
  $8B9C,$01 Exchange the #REGaf register with the shadow #REGaf register.
  $8B9D,$03 Jump to #R$8BA1 if this bit isn't set.
  $8BA0,$01 Add the fraction to the total.
@ $8BA1 label=Rotate_Points_FirstSine_NinthBit_Halve
  $8BA1,$04 Halve the total.
  $8BA5,$03 Jump to #R$8BA9 if this bit isn't set.
  $8BA8,$01 Add the fraction to the total.
@ $8BA9 label=Rotate_Points_FirstSine_TenthBit_Halve
  $8BA9,$04 Halve the total.
  $8BAD,$03 Jump to #R$8BB1 if this bit isn't set.
  $8BB0,$01 Add the fraction to the total.
@ $8BB1 label=Rotate_Points_FirstSine_EleventhBit_Halve
  $8BB1,$04 Halve the total.
  $8BB5,$03 Jump to #R$8BB9 if this bit isn't set.
  $8BB8,$01 Add the fraction to the total.
@ $8BB9 label=Rotate_Points_FirstSine_TwelfthBit_Halve
  $8BB9,$04 Halve the total.
  $8BBD,$03 Jump to #R$8BC1 if this bit isn't set.
  $8BC0,$01 Add the fraction to the total.
@ $8BC1 label=Rotate_Points_FirstSine_ThirteenthBit_Halve
  $8BC1,$04 Halve the total.
  $8BC5,$03 Jump to #R$8BC9 if this bit isn't set.
  $8BC8,$01 Add the fraction to the total.
@ $8BC9 label=Rotate_Points_FirstSine_FourteenthBit_Halve
  $8BC9,$04 Halve the total.
  $8BCD,$03 Jump to #R$8BD1 if this bit isn't set.
  $8BD0,$01 Add the fraction to the total.
@ $8BD1 label=Rotate_Points_FirstSine_FifteenthBit_Halve
  $8BD1,$04 Halve the total.
N $8BD5 Combine this part with the distance from the first pass.
  $8BD5,$02 Move to the next result.
  $8BD7,$05 Jump to #R$8BF2 if this part should be added.
  $8BDC,$07 Subtract it from the result.
  $8BE3,$01 Switch to the shadow registers.
  $8BE4,$04 Move on to the next point, and jump back to #R$8B4F until they're
. all done.
  $8BE8,$04 Remember where the distances ended up.
  $8BEC,$04 Restore the real stack pointer.
  $8BF0,$01 Switch to the shadow registers.
  $8BF1,$01 Return.
N $8BF2 The two signs match.
@ $8BF2 label=Rotate_Points_FirstSine_Add
  $8BF2,$05 Add it to the result.
  $8BF7,$01 Switch to the shadow registers.
  $8BF8,$04 Move on to the next point, and jump back to #R$8B4F until they're
. all done.
  $8BFC,$04 Remember where the distances ended up.
  $8C00,$04 Restore the real stack pointer.
  $8C04,$01 Switch to the shadow registers.
  $8C05,$01 Return.

u $8C06
S $8C06,$36

c $8C3C Display View
@ $8C3C label=Display_View
D $8C3C Copies the finished picture from the buffer to the screen, and then
. clears the buffer for the next one. The demo changes the first instruction to
. a <code>RET</code> to stop anything from being displayed, and #R$ADD4 does the
. same to #R$8C5E to stop the buffer from being cleared.
N $8C3C The view starts part way down the first third of the screen, so those
. three character rows are copied separately.
  $8C3C,$06 Point #REGhl at the buffer and #REGde at the sixth character row of
. the screen.
  $8C42,$02 Set a counter for the #N$08 pixel rows.
@ $8C44 label=Display_View_Loop
  $8C44,$09 Copy this pixel row of all three character rows.
  $8C4D,$06 Move down one pixel row, and jump back to #R$8C44 until they're all
. done.
  $8C53,$0B Copy the other two thirds of the view to the screen.
N $8C5E The picture is on the screen, so clear the buffer.
@ $8C5E label=Clear_ViewBuffer
  $8C5E,$08 Set up the same #N$08 pixel rows of the buffer.
@ $8C66 label=Clear_ViewBuffer_Loop
  $8C66,$0B Clear this pixel row of all three character rows.
  $8C71,$06 Move down one pixel row, and jump back to #R$8C66 until they're all
. done.
  $8C77,$0D Clear the rest of the buffer.
  $8C84,$01 Return.

u $8C85
S $8C85,$1B

b $8CA0 Default High Scores
@ $8CA0 label=Default_HighScores
D $8CA0 Copied to #R$F700 when the game starts. The scores are decimal, and
. count in thousands of points. Each set of initials is packed into a word, with
. five bits for each letter.
W $8CA0,$10,$02 Scores.
W $8CB0,$02 Room for the score which drops off the end.
W $8CB2,$02 "BIL".
W $8CB4,$02 "AAA".
W $8CB6,$02 "QSG".
W $8CB8,$02 "UIA".
W $8CBA,$02 "ILM".
W $8CBC,$02 "CVE".
W $8CBE,$02 "KAS".
W $8CC0,$02 "AAA".
W $8CC2,$02 Room for the initials which drop off the end.

u $8CC4
S $8CC4,$A4

c $8D68 Find Clear Sections
@ $8D68 label=Find_ClearSections
D $8D68 The landscape can be copied quickly where there's nothing in front of
. it. This finds the columns which are to the left of, between, and to the right
. of the enemy and the nearest obstacle.
  $8D68,$07 Fetch the right edge of the enemy, relative to the left of the view.
M $8D6F,$0C Convert this to a column in #REGb, and jump to #R$8D82 if it's on
. the screen.
  $8D6F,$01
  $8D70,$02,b$01 Keep only bits 3-7.
  $8D72,$09
N $8D7B Use an impossible column if the edge is outside of the view.
  $8D7B,$05 Jump to #R$8D82 if the edge is off the right of the view.
  $8D80,$02 The edge is off the left of the view.
N $8D82 Do the same for the left edge of the enemy.
@ $8D82 label=Find_ClearSections_EnemyLeft
M $8D82,$10 Convert the left edge to a column in #REGc, and jump to #R$8D99 if
. it's on the screen.
  $8D82,$05
  $8D87,$02,b$01 Keep only bits 3-7.
  $8D89,$09
  $8D92,$05 Jump to #R$8D99 if the edge is off the right of the view.
  $8D97,$02 The edge is off the left of the view.
N $8D99 Next is the right edge of the obstacle.
@ $8D99 label=Find_ClearSections_ObstacleRight
M $8D99,$10 Convert the right edge to a column in #REGl, and jump to #R$8DB0 if
. it's on the screen.
  $8D99,$05
  $8D9E,$02,b$01 Keep only bits 3-7.
  $8DA0,$09
  $8DA9,$05 Jump to #R$8DB0 if the edge is off the right of the view.
  $8DAE,$02 The edge is off the left of the view.
N $8DB0 Last is the left edge of the obstacle.
@ $8DB0 label=Find_ClearSections_ObstacleLeft
M $8DB0,$12 Convert the left edge to a column in #REGe, with the right edge in
. #REGd, and jump to #R$8DC9 if it's on the screen.
  $8DB0,$07
  $8DB7,$02,b$01 Keep only bits 3-7.
  $8DB9,$09
  $8DC2,$05 Jump to #R$8DC9 if the edge is off the right of the view.
  $8DC7,$02 The edge is off the left of the view.
N $8DC9 Put whichever object is furthest left into #REGbc.
@ $8DC9 label=Find_ClearSections_SortObjects
  $8DC9,$05 Jump to #R$8DD3 if they're already in order.
  $8DCE,$05 Swap the two objects over.
N $8DD3 Everything to the left of the first object is clear.
@ $8DD3 label=Find_ClearSections_FirstWidth
  $8DD3,$06 Make sure that the first width isn't negative.
@ $8DD9 label=Find_ClearSections_TestOverlap
  $8DD9,$05 Jump to #R$8DEB if the second object finishes further right than the
. first.
N $8DDE The second object is hidden within the first, so there's no gap between
. them.
  $8DDE,$09 Find the clear width to the right of the first object, and jump to
. #R$8DFF if it's valid.
  $8DE7,$01 Make the width zero.
  $8DE8,$03 Jump to #R$8DFF.
N $8DEB There are two separate objects.
@ $8DEB label=Find_ClearSections_SeparateObjects
  $8DEB,$08 Find the clear width to the right of the second object, and don't
. let it be negative.
@ $8DF3 label=Find_ClearSections_GapWidth
  $8DF3,$07 Find the width of the gap between the objects, and don't let it be
. negative.
@ $8DFA label=Find_ClearSections_GapStart
  $8DFA,$05 Set where the gap starts, and put the widths into the right
. registers.
N $8DFF All of the clear sections are known, so keep them for #R$8E08 and
. #R$8E38.
@ $8DFF label=Find_ClearSections_Store
  $8DFF,$04 Store the result at *#R$FE24.
  $8E03,$04 Store the result at *#R$FE26.
  $8E07,$01 Return.

c $8E08 Find Landscape Behind Objects
@ $8E08 label=Find_Landscape_BehindObjects
D $8E08 Works out the columns which #R$8D68 left over. These have something in
. front of them, so they need more care.
  $8E08,$08 Fetch the clear sections.
  $8E10,$05 Jump to #R$8E21 if there's a gap between two objects.
N $8E15 There's only one section behind objects, between the clear left and
. right sections.
  $8E15,$09 Set the start and the width of the section, with no second section.
  $8E1E,$03 Jump to #R$8E2F.
N $8E21 There's a section behind an object on each side of the gap.
@ $8E21 label=Find_Landscape_BehindObjects_TwoSections
  $8E21,$0E Set the start and the width of both sections.
N $8E2F Both sections are known, so keep them for #R$8F53.
@ $8E2F label=Find_Landscape_BehindObjects_Store
  $8E2F,$04 Store the result at *#R$FE28.
  $8E33,$04 Store the result at *#R$FE2A.
  $8E37,$01 Return.

c $8E38 Draw Landscape
@ $8E38 label=Draw_Landscape
D $8E38 Copies the landscape for the clear sections found by #R$8D68, and then
. draws the horizon beneath it.
N $8E38 The stack pointer is used to read the landscape, two bytes at a time.
  $8E38,$08 Point #REGsp at the landscape, starting from the direction which the
. player is facing.
  $8E40,$05 Fetch the width of the clear section on the left.
  $8E45,$02 Start at the left of the view.
N $8E47 Each column is two tiles, one above the other.
@ $8E47 label=Draw_Landscape_Left
  $8E47,$04 Point #REGhl at the top of the column in the buffer.
  $8E4B,$04 Jump to #R$8E7D if the section is finished.
N $8E4F The buffer's rows are #N$0100 bytes apart, so each tile is copied
. straight down.
  $8E4F,$13 Copy the top tile.
  $8E62,$04 Move down to the bottom tile.
  $8E66,$13 Copy the bottom tile.
  $8E79,$04 Move on to the next column, and jump back to #R$8E47.
N $8E7D In each of these pictures, the part which has just been drawn is
. #INK$06.
N $8E7D #UDGTABLE(default,centre)
. { =h The clear section on the left }
. { #SCENE#SIM(start=$A5AE,stop=$8E7D)
. #SECTION$00,$04(landscape-left)#POPS }
. UDGTABLE#
N $8E7D Next is the clear section on the right.
@ $8E7D label=Draw_Landscape_StartRight
  $8E7D,$16 Point #REGsp at the landscape for this section. There are #N$10
. bytes in each column.
N $8E93 Go through the columns from left to right.
  $8E93,$03 Point #REGl at the first column of this section.
@ $8E96 label=Draw_Landscape_Right
  $8E96,$04 Point #REGhl at the top of the column in the buffer.
  $8E9A,$04 Jump to #R$8ECC if the section is finished.
  $8E9E,$13 Copy the top tile.
  $8EB1,$04 Move down to the bottom tile.
  $8EB5,$13 Copy the bottom tile.
  $8EC8,$04 Move on to the next column, and jump back to #R$8E96.
N $8ECC #UDGTABLE(default,centre)
. { =h The clear section on the right }
. { #SCENE#SIM(start=$A5AE,stop=$8ECC)
. #SECTION$1D,$03(landscape-right)#POPS }
. UDGTABLE#
N $8ECC Last is the gap in the middle.
@ $8ECC label=Draw_Landscape_StartMiddle
  $8ECC,$16 Point #REGsp at the landscape for this section.
N $8EE2 Go through the columns from left to right.
  $8EE2,$03 Point #REGl at the first column of this section.
@ $8EE5 label=Draw_Landscape_Middle
  $8EE5,$04 Point #REGhl at the top of the column in the buffer.
  $8EE9,$04 Jump to #R$8F1B if the section is finished.
  $8EED,$13 Copy the top tile.
  $8F00,$04 Move down to the bottom tile.
  $8F04,$13 Copy the bottom tile.
  $8F17,$04 Move on to the next column, and jump back to #R$8EE5.
N $8F1B #UDGTABLE(default,centre)
. { =h The gap in the middle }
. { #SCENE#SIM(start=$A5AE,stop=$8F1B)
. #SECTION$0F,$08(landscape-middle)#POPS }
. UDGTABLE#
N $8F1B Draw the horizon as a dotted line, but only in the clear sections.
@ $8F1B label=Draw_Horizon
  $8F1B,$0F Jump to #R$8F2E if there's nothing clear on the left.
@ $8F2A label=Draw_Horizon_Left_Loop
  $8F2A,$04 Draw the horizon from the left.
@ $8F2E label=Draw_Horizon_Right
  $8F2E,$05 Jump to #R$8F3A if there's nothing clear on the right.
  $8F33,$07 Draw the horizon from the right, moving backwards.
@ $8F36 label=Draw_Horizon_Right_Loop
N $8F3A The horizon also has to fill the gap in the middle.
@ $8F3A label=Draw_Horizon_Middle
  $8F3A,$10 Point #REGhl at the start of the gap, and jump to #R$8F4E if there
. isn't one.
@ $8F4A label=Draw_Horizon_Middle_Loop
  $8F4A,$04 Draw the horizon in the gap.
N $8F4E #UDGTABLE(default,centre)
. { =h The horizon }
. { #SCENE#SIM(start=$A5AE,stop=$8F4E)
. #POKES$5800,$44,$0300;$59A0,$46,$04;$59AF,$46,$08;$59BD,$46,$03
. #SCR$02,$00,$08,$20,$09,$DF00,$5800(landscape-horizon)#POPS }
. UDGTABLE#
N $8F4E The landscape is finished.
@ $8F4E label=Draw_Horizon_Finish
  $8F4E,$04 Restore the real stack pointer.
  $8F52,$01 Return.

c $8F53 Draw Landscape Behind Objects
@ $8F53 label=Draw_Landscape_BehindObjects
D $8F53 Draws the landscape behind the objects, for the sections found by
. #R$8E08. Objects are only outlines, so each column is drawn downwards until it
. meets one, to leave the inside of the object empty.
N $8F53 In each of these pictures, the part which has just been drawn is
. #INK$06.
N $8F53 #UDGTABLE(default,centre)
. { =h The first section }
. { #SCENE#SIM(start=$A5AE,stop=$8F56)
. #SECTION$04,$0B(landscape-first-section) }
. { =h The second section }
. { #SIM(start=$8F56,stop=$A5BA)
. #SECTION$17,$06(landscape-second-section)#POPS }
. UDGTABLE#
  $8F53,$03 Call #R$8F61.
  $8F56,$08 Set the second section as the one to draw.
  $8F5E,$03 Jump to #R$8F69.
N $8F61 Set up the first section.
@ $8F61 label=Draw_Landscape_BehindObjects_Start
  $8F61,$08 Set the first section as the one to draw.
N $8F69 Draw the section at *#R$FE30.
@ $8F69 label=Draw_Landscape_BehindObjects_Section
  $8F69,$01 Keep the first column of the section in #REGa.
  $8F6A,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $8F6E,$11 Point #REGsp at the landscape for this section.
  $8F7F,$07 Move the width into #REGb, and jump to #R$9093 if there's nothing to
. draw.
  $8F86,$02 Point #REGl at the first column of this section.
N $8F88 Work across from the left of the section.
@ $8F88 label=Draw_Landscape_BehindObjects_FromLeft
  $8F88,$04 Point #REGhl at the top of the column in the buffer.
  $8F8C,$05 Jump to #R$8FFB if an object already covers the top of this column.
N $8F91 Copy one row at a time, and stop as soon as there's something in the
. way.
  $8F91,$28 Copy the top tile.
  $8FB9,$07 Move down to the bottom tile.
  $8FC0,$28 Copy the bottom tile.
@ $8FE8 label=Draw_Landscape_BehindObjects_FromLeft_Next
  $8FE8,$03 Move on to the next column, and jump back to #R$8F88 until they're
. all done.
N $8FEB The whole section has been drawn.
  $8FEB,$03 Jump to #R$9093.
N $8FEE There was something in the way, so skip the rest of this column's
. landscape. Where this starts depends on how many rows were copied.
@ $8FEE label=Draw_Landscape_BehindObjects_FromLeft_DiscardSeven
M $8FEE,$07 Discard the remaining rows.
  $8FEE,$01
@ $8FEF label=Draw_Landscape_BehindObjects_FromLeft_DiscardSix
  $8FEF,$01
@ $8FF0 label=Draw_Landscape_BehindObjects_FromLeft_DiscardFive
  $8FF0,$01
@ $8FF1 label=Draw_Landscape_BehindObjects_FromLeft_DiscardFour
  $8FF1,$01
@ $8FF2 label=Draw_Landscape_BehindObjects_FromLeft_DiscardThree
  $8FF2,$01
@ $8FF3 label=Draw_Landscape_BehindObjects_FromLeft_DiscardTwo
  $8FF3,$01
@ $8FF4 label=Draw_Landscape_BehindObjects_FromLeft_DiscardOne
  $8FF4,$01
  $8FF5,$03 Move on to the next column, and jump back to #R$8F88 until they're
. all done.
N $8FF8 The whole section has been drawn.
  $8FF8,$03 Jump to #R$9093.
N $8FFB An object reaches the top of the landscape. Carry on from the other end
. of the section, moving left until the object is reached again.
@ $8FFB label=Draw_Landscape_BehindObjects_SwitchSides
  $8FFB,$04 Count this column, and jump to #R$9093 if it was the last one.
  $8FFF,$1E Point #REGsp at the landscape for the last column of the section.
  $901D,$03 Point #REGl at the last column of the section.
N $9020 Copy the next column to the left.
@ $9020 label=Draw_Landscape_BehindObjects_FromRight
  $9020,$04 Point #REGhl at the top of the column in the buffer.
  $9024,$05 Jump to #R$9093 if the object has been reached.
N $9029 Copy one row at a time, and stop as soon as there's something in the
. way.
  $9029,$29 Copy the top tile.
  $9052,$07 Move down to the bottom tile.
  $9059,$28 Copy the bottom tile.
N $9081 Move back to the previous column.
@ $9081 label=Draw_Landscape_BehindObjects_FromRight_Next
  $9081,$10 Move the landscape pointer back by #N$10 bytes.
  $9091,$02 Jump back to #R$9020 until the section is finished.
N $9093 This section is done.
@ $9093 label=Draw_Landscape_BehindObjects_SectionDone
  $9093,$04 Restore the real stack pointer.
  $9097,$01 Return.

u $9098
S $9098,$22

c $90BA Update Radar
@ $90BA label=Update_Radar
D $90BA Moves the radar's sweep on by one frame, and plots the enemy.
R $90BA HL Sideways position of the enemy
R $90BA DE Distance to the enemy
N $90BA One full turn of the sweep, with an enemy getting closer:
. #UDGTABLE(default,centre)
. { #SCENE#FOR$01,$18||@@|
. #SIM(start=$90BA,stop=$9122,hl=$3000-@@*$0180,de=$6000-@@*$0300,sp=$FF00)
. #SCR$04,$0C,$00,$08,$05(*radar-enemy-@@)||
. #ANIMATE$08,$18(radar-enemy)#POPS }
. UDGTABLE#
  $90BA,$02 Stash #REGhl and #REGde on the stack.
  $90BC,$05 Remove the enemy from where it was last plotted.
  $90C1,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $90C5,$06 Fetch the angle and the size of the current frame.
N $90CB Remove the old sweep.
@ $90CB label=Update_Radar_Clear_Loop
  $90CB,$05 Clear each byte of the current frame.
  $90D0,$04 Remember where the next frame is.
  $90D4,$05 Jump to #R$90E1 unless this is the end of the frames.
  $90D9,$08 Go back to the first frame.
N $90E1 Draw the new sweep.
@ $90E1 label=Update_Radar_Draw_Loop
  $90E1,$05 Copy each byte of the frame to the screen.
  $90E6,$04 Restore the real stack pointer.
N $90EA Scale the enemy's position down to fit on the radar.
M $90EA,$13 Work out the row from the distance.
  $90EA,$04
  $90EE,$02,b$01 Keep only bits 2-7.
  $90F0,$0D
  $90FD,$07 Fetch the address of this row from #R$F800, and change it from the
. buffer to the screen.
M $9104,$17 Fetch the column and pixel from #R$FA00.
  $9104,$03
  $9107,$02,b$01 Keep only bits 2-7.
  $9109,$12
  $911B,$03 Merge the pixel onto the screen.
  $911E,$03 Remember where it was plotted.
  $9121,$01 Plot it.
  $9122,$01 Return.

u $9123
S $9123,$0F

c $9132 Read Keyboard
@ $9132 label=Read_Keyboard
D $9132 Each track has its own keys for forwards and backwards. The two tracks
. are combined to give a single movement.
R $9132 A Unused; the game clears this first
R $9132 O:A Movement: bit 7 for forwards, bit 6 for backwards, bit 5 for left, bit 4 for right, bit 3 for a fast left turn, bit 2 for a fast right turn
  $9132,$02 Start with nothing pressed.
  $9134,$0B Read the two rows at the bottom left of the keyboard (CAPS SHIFT to
. V, and A to G).
  $913F,$04 Jump to #R$9145 if none of these are pressed.
  $9143,$02 The left track is moving backwards.
@ $9145 label=Read_Keyboard_TopLeft
  $9145,$0C Read the two rows at the top left of the keyboard (Q to T, and 1 to
. 5).
  $9151,$02 Jump to #R$9155 if none of these are pressed.
  $9153,$02 The left track is moving forwards.
@ $9155 label=Read_Keyboard_BottomRight
  $9155,$0C Read the two rows at the bottom right of the keyboard (ENTER to H,
. and SPACE to B).
  $9161,$02 Jump to #R$9165 if none of these are pressed.
  $9163,$02 The right track is moving backwards.
@ $9165 label=Read_Keyboard_TopRight
M $9165,$0E Read the two rows at the top right of the keyboard (P to Y, and 9 to
. 6).
  $9165,$0B
  $9170,$02,b$01 Keep only bits 1-7.
  $9172,$01
  $9173,$02 Jump to #R$9177 if none of these are pressed.
  $9175,$02 The right track is moving forwards.
@ $9177 label=Read_Keyboard_StoreFire
M $9177,$08 Set the lowest bit if 0 is pressed to fire.
  $9177,$03
  $917A,$02,b$01 Keep only bit 0.
  $917C,$03
N $917F Pressing both directions for the same track cancels them out.
@ $917F label=Read_Keyboard_TestRightTrack
  $917F,$01 Keep a copy of the movement in #REGc.
M $9180,$07 Jump to #R$918A unless the right track is being told to move both
. ways.
  $9180,$01
  $9181,$02,b$01 Keep only bits 1 and 2.
  $9183,$04
  $9187,$03 Stop the right track.
@ $918A label=Read_Keyboard_TestLeftTrack
M $918A,$07 Jump to #R$9194 unless the left track is being told to move both
. ways.
  $918A,$01
  $918B,$02,b$01 Keep only bits 3 and 4.
  $918D,$04
  $9191,$03 Stop the left track.
N $9194 Deal with the fire button.
@ $9194 label=Read_Keyboard_TestFire
M $9194,$05 Jump to #R$919E if fire isn't pressed.
  $9194,$01
  $9195,$02,b$01 Keep only bit 0.
  $9197,$02
  $9199,$03 Set *#R$FE54.
  $919C,$02 Leave just the tracks.
N $919E Turn the tracks into a movement.
@ $919E label=Read_Keyboard_FindMovement
  $919E,$04 Jump to #R$91A4 if either track is moving.
  $91A2,$01 Nothing is moving.
  $91A3,$01 Return.
N $91A4 See what the right track is doing.
@ $91A4 label=Read_Keyboard_TestRightForwards
  $91A4,$04 Jump to #R$91B7 unless the right track is moving forwards.
  $91A8,$04 Jump to #R$91AF unless the left track is moving backwards.
  $91AC,$02 The tracks are moving in opposite directions, so turn left quickly.
  $91AE,$01 Return.
N $91AF The right track is moving forwards.
@ $91AF label=Read_Keyboard_RightForwards
  $91AF,$05 Return with forwards if the left track is too.
  $91B4,$02 Only the right track is moving, so go forwards and turn left.
  $91B6,$01 Return.
N $91B7 The right track isn't moving forwards.
@ $91B7 label=Read_Keyboard_TestRightBackwards
  $91B7,$04 Jump to #R$91CA unless the right track is moving backwards.
  $91BB,$04 Jump to #R$91C2 unless the left track is moving forwards.
  $91BF,$02 The tracks are moving in opposite directions, so turn right quickly.
  $91C1,$01 Return.
N $91C2 The right track is moving backwards.
@ $91C2 label=Read_Keyboard_RightBackwards
  $91C2,$05 Return with backwards if the left track is too.
  $91C7,$02 Only the right track is moving, so go backwards and turn right.
  $91C9,$01 Return.
N $91CA Only the left track is moving.
@ $91CA label=Read_Keyboard_LeftOnly
  $91CA,$04 Jump to #R$91D1 if the left track is moving forwards.
  $91CE,$02 Go backwards and turn left.
  $91D0,$01 Return.
N $91D1 The left track is moving forwards.
@ $91D1 label=Read_Keyboard_LeftForwards
  $91D1,$02 Go forwards and turn right.
  $91D3,$01 Return.
N $91D4 Unused.
  $91D4,$01 Return.

u $91D5
S $91D5,$11

c $91E6 Turn Object
@ $91E6 label=Turn_Object
D $91E6 When the player turns, everything else has to move around them instead.
. This jumps to one of the four turning routines, which was chosen by #R$A728.
R $91E6 HL Direction the object is facing
R $91E6 DE Sideways position of the object
R $91E6 BC Distance to the object
R $91E6 O:HL New direction
R $91E6 O:DE New sideways position
R $91E6 O:BC New distance
  $91E6,$01 Stash #REGhl on the stack.
  $91E7,$04 Jump to the address held at *#R$FE5C.
N $91EB The player is turning left. For a small turn, each position only needs a
. small fraction of the other one added to it or taken away.
@ $91EB label=Turn_Object_Left
  $91EB,$05 Turn the object by one step.
  $91F0,$02 Stash #REGde and #REGbc on the stack.
  $91F2,$08 Make the high byte of the distance positive.
@ $91FA label=Turn_Object_Left_MultiplyDistance
  $91FA,$13 Multiply it to find how far the object moves sideways.
  $920D,$04 Jump to #R$9215 if the distance is negative.
  $9211,$01 Move the object to the right.
  $9212,$03 Jump to #R$9219.
N $9215 The object is behind the player, so it moves the other way.
@ $9215 label=Turn_Object_Left_MoveLeft
  $9215,$04 Move the object to the left.
N $9219 Now find how much the distance changes, using the original sideways
. position.
@ $9219 label=Turn_Object_Left_FindDistance
  $9219,$02 Restore #REGde and #REGbc from the stack.
  $921B,$01 Stash #REGhl on the stack.
  $921C,$08 Make the high byte of the sideways position positive.
@ $9224 label=Turn_Object_Left_MultiplySideways
  $9224,$13 Multiply it to find how much the distance changes.
  $9237,$04 Jump to #R$923F if the sideways position is positive.
  $923B,$01 Move the object further away.
  $923C,$03 Jump to #R$9243.
N $923F The object is to the right of the player.
@ $923F label=Turn_Object_Left_MoveCloser
  $923F,$04 Move the object closer.
N $9243 Return the new position.
@ $9243 label=Turn_Object_Left_Finish
  $9243,$04 Move the distance into #REGbc, and restore the new sideways position
. and direction.
  $9247,$01 Return.
N $9248 Unused.
S $9248,$02
N $924A The player is turning right.
@ $924A label=Turn_Object_Right
  $924A,$07 Turn the object by one step the other way, and jump to #R$9254 if
. this is still valid.
  $9251,$03 Wrap around to the highest direction.
@ $9254 label=Turn_Object_Right_StoreDirection
  $9254,$03 Stash #REGhl, #REGde and #REGbc on the stack.
  $9257,$08 Make the high byte of the distance positive.
@ $925F label=Turn_Object_Right_MultiplyDistance
  $925F,$13 Multiply it to find how far the object moves sideways.
  $9272,$04 Jump to #R$927A if the distance is positive.
  $9276,$01 Move the object to the right.
  $9277,$03 Jump to #R$927E.
N $927A The object is in front of the player.
@ $927A label=Turn_Object_Right_MoveLeft
  $927A,$04 Move the object to the left.
N $927E Now find how much the distance changes, using the original sideways
. position.
@ $927E label=Turn_Object_Right_FindDistance
  $927E,$02 Restore #REGde and #REGbc from the stack.
  $9280,$01 Stash #REGhl on the stack.
  $9281,$08 Make the high byte of the sideways position positive.
@ $9289 label=Turn_Object_Right_MultiplySideways
  $9289,$13 Multiply it to find how much the distance changes.
  $929C,$04 Jump to #R$92A4 if the sideways position is negative.
  $92A0,$01 Move the object further away.
  $92A1,$03 Jump to #R$92A8.
N $92A4 The object is to the left of the player.
@ $92A4 label=Turn_Object_Right_MoveCloser
  $92A4,$04 Move the object closer.
N $92A8 Return the new position.
@ $92A8 label=Turn_Object_Right_Finish
  $92A8,$04 Move the distance into #REGbc, and restore the new sideways position
. and direction.
  $92AC,$01 Return.
N $92AD Unused.
S $92AD,$01
N $92AE The player is turning left quickly.
@ $92AE label=Turn_Object_FastLeft
  $92AE,$06 Turn the object by two steps.
  $92B4,$02 Stash #REGde and #REGbc on the stack.
  $92B6,$08 Make the high byte of the distance positive.
@ $92BE label=Turn_Object_FastLeft_MultiplyDistance
  $92BE,$14 Multiply it to find how far the object moves sideways, which is
. twice as far as in #R$91EB.
  $92D2,$04 Jump to #R$92DA if the distance is negative.
  $92D6,$01 Move the object to the right.
  $92D7,$03 Jump to #R$92DE.
N $92DA The object is behind the player, so it moves the other way.
@ $92DA label=Turn_Object_FastLeft_MoveLeft
  $92DA,$04 Move the object to the left.
N $92DE Now find how much the distance changes, using the original sideways
. position.
@ $92DE label=Turn_Object_FastLeft_FindDistance
  $92DE,$02 Restore #REGde and #REGbc from the stack.
  $92E0,$01 Stash #REGhl on the stack.
  $92E1,$08 Make the high byte of the sideways position positive.
@ $92E9 label=Turn_Object_FastLeft_MultiplySideways
  $92E9,$14 Multiply it to find how much the distance changes.
  $92FD,$04 Jump to #R$9305 if the sideways position is positive.
  $9301,$01 Move the object further away.
  $9302,$03 Jump to #R$9309.
N $9305 The object is to the right of the player.
@ $9305 label=Turn_Object_FastLeft_MoveCloser
  $9305,$04 Move the object closer.
N $9309 Return the new position.
@ $9309 label=Turn_Object_FastLeft_Finish
  $9309,$04 Move the distance into #REGbc, and restore the new sideways position
. and direction.
  $930D,$01 Return.
N $930E Unused.
S $930E,$04
N $9312 The player is turning right quickly.
@ $9312 label=Turn_Object_FastRight
  $9312,$08 Turn the object by two steps the other way, and jump to #R$931C if
. this is still valid.
  $931A,$02 Wrap around to the highest directions.
@ $931C label=Turn_Object_FastRight_StoreDirection
  $931C,$03 Stash #REGhl, #REGde and #REGbc on the stack.
  $931F,$08 Make the high byte of the distance positive.
@ $9327 label=Turn_Object_FastRight_MultiplyDistance
  $9327,$14 Multiply it to find how far the object moves sideways, which is
. twice as far as in #R$924A.
  $933B,$04 Jump to #R$9343 if the distance is positive.
  $933F,$01 Move the object to the right.
  $9340,$03 Jump to #R$9347.
N $9343 The object is in front of the player.
@ $9343 label=Turn_Object_FastRight_MoveLeft
  $9343,$04 Move the object to the left.
N $9347 Now find how much the distance changes, using the original sideways
. position.
@ $9347 label=Turn_Object_FastRight_FindDistance
  $9347,$02 Restore #REGde and #REGbc from the stack.
  $9349,$01 Stash #REGhl on the stack.
  $934A,$08 Make the high byte of the sideways position positive.
@ $9352 label=Turn_Object_FastRight_MultiplySideways
  $9352,$14 Multiply it to find how much the distance changes.
  $9366,$04 Jump to #R$936E if the sideways position is negative.
  $936A,$01 Move the object further away.
  $936B,$03 Jump to #R$9372.
N $936E The object is to the left of the player.
@ $936E label=Turn_Object_FastRight_MoveCloser
  $936E,$04 Move the object closer.
N $9372 Return the new position.
@ $9372 label=Turn_Object_FastRight_Finish
  $9372,$04 Move the distance into #REGbc, and restore the new sideways position
. and direction.
  $9376,$01 Return.

u $9377
S $9377,$13

c $938A Find Bearing
@ $938A label=Find_Bearing
D $938A Works out the direction from the player to an object, where a complete
. turn is #N$0100 and straight ahead is zero.
R $938A HL Sideways position of the object
R $938A DE Distance to the object
R $938A O:A Bearing
  $938A,$03 #REGb keeps track of which part of the circle the object is in.
  $938D,$04 Jump to #R$939A if the object isn't to the left.
  $9391,$09 Make the sideways position positive, and set the top bit of #REGb.
@ $939A label=Find_Bearing_DoubleSideways
  $939A,$02 Double the sideways position, and keep it on the stack.
  $939C,$05 Jump to #R$93A9 if the object isn't behind the player.
  $93A1,$08 Make the distance positive, and set bit 6 of #REGb.
@ $93A9 label=Find_Bearing_DoubleDistance
  $93A9,$04 Double the distance as well.
  $93AD,$0D Jump to #R$93C3 if the distance is the larger of the two.
  $93BA,$04 Swap them over, so that the smaller is always divided by the larger.
  $93BE,$01 Keep #REGb in step with #REGh.
  $93BF,$01 Exchange the #REGaf register with the shadow #REGaf register.
  $93C0,$02,b$01 Set bit 5 to show that they were swapped.
  $93C2,$01 Exchange the #REGaf register with the shadow #REGaf register.
N $93C3 Divide the smaller by the larger, one bit at a time.
@ $93C3 label=Find_Bearing_Divide
  $93C3,$03 Start with nothing in the result, and fetch the smaller of the two.
  $93C6,$05 Double the remainder, and bring in the next bit.
  $93CB,$03 Jump to #R$93D0 if there isn't enough to subtract.
@ $93CE label=Find_Bearing_Divide_FirstBit_Subtract
  $93CE,$02 Subtract, and set this bit of the result.
@ $93D0 label=Find_Bearing_Divide_SecondBit
  $93D0,$05 Double the remainder, and bring in the next bit.
  $93D5,$03 Jump to #R$93DA if there isn't enough to subtract.
@ $93D8 label=Find_Bearing_Divide_SecondBit_Subtract
  $93D8,$02 Subtract, and set this bit of the result.
@ $93DA label=Find_Bearing_Divide_ThirdBit
  $93DA,$05 Double the remainder, and bring in the next bit.
  $93DF,$03 Jump to #R$93E4 if there isn't enough to subtract.
@ $93E2 label=Find_Bearing_Divide_ThirdBit_Subtract
  $93E2,$02 Subtract, and set this bit of the result.
@ $93E4 label=Find_Bearing_Divide_FourthBit
  $93E4,$05 Double the remainder, and bring in the next bit.
  $93E9,$03 Jump to #R$93EE if there isn't enough to subtract.
@ $93EC label=Find_Bearing_Divide_FourthBit_Subtract
  $93EC,$02 Subtract, and set this bit of the result.
@ $93EE label=Find_Bearing_Divide_FifthBit
  $93EE,$05 Double the remainder, and bring in the next bit.
  $93F3,$03 Jump to #R$93F8 if there isn't enough to subtract.
@ $93F6 label=Find_Bearing_Divide_FifthBit_Subtract
  $93F6,$02 Subtract, and set this bit of the result.
@ $93F8 label=Find_Bearing_Divide_SixthBit
  $93F8,$05 Double the remainder, and bring in the next bit.
  $93FD,$03 Jump to #R$9402 if there isn't enough to subtract.
@ $9400 label=Find_Bearing_Divide_SixthBit_Subtract
  $9400,$02 Subtract, and set this bit of the result.
@ $9402 label=Find_Bearing_Divide_SeventhBit
  $9402,$05 Double the remainder, and bring in the next bit.
  $9407,$03 Jump to #R$940C if there isn't enough to subtract.
@ $940A label=Find_Bearing_Divide_SeventhBit_Subtract
  $940A,$02 Subtract, and set this bit of the result.
@ $940C label=Find_Bearing_Divide_EighthBit
  $940C,$05 Double the remainder, and bring in the next bit.
  $9411,$03 Jump to #R$9416 if there isn't enough to subtract.
@ $9414 label=Find_Bearing_Divide_EighthBit_Subtract
  $9414,$02 Subtract, and set this bit of the result.
N $9416 Convert the ratio to an angle, and then adjust it for the part of the
. circle that the object is in.
@ $9416 label=Find_Bearing_FetchAngle
  $9416,$04 Fetch the angle from #R$7B00.
  $941A,$08 Jump to #R$9425 if the two weren't swapped.
  $9422,$03 Measure the angle from the side instead of from straight ahead.
@ $9425 label=Find_Bearing_KeepAngle
  $9425,$01 Keep the angle in #REGc.
  $9426,$05 Jump to #R$9437 if the object is in front of the player.
  $942B,$05 Jump to #R$9433 if the object is to the right.
  $9430,$02 The object is behind and to the left.
  $9432,$01 Return.
N $9433 The object is behind and to the right.
@ $9433 label=Find_Bearing_BehindRight
  $9433,$03 Measure the angle from directly behind.
  $9436,$01 Return.
N $9437 The object is in front of the player.
@ $9437 label=Find_Bearing_InFront
  $9437,$03 Return if the object is to the right.
  $943A,$02 The object is to the left, so the bearing is negative.
  $943C,$01 Return.

u $943D
S $943D,$15

c $9452 Draw Panel Image
@ $9452 label=Draw_PanelImage
D $9452 Copies an image to the screen. It has to fit within one character row.
R $9452 HL Address of the image
N $9452 The panel at the start of a game, and then with some of its messages:
. #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$AD0D,stop=$AD18,sp=$FF00)#POKES$4000,$00,$1800
. #SIM(start=$B0D7,stop=$9644,sp=$FF00)
. #SCR$02,$00,$00,$20,$05,$4000,$5800(panel) }
. { #SIM(start=$9452,stop=$9475,hl=$CEAA)
. #SIM(start=$9452,stop=$9475,hl=$CF9E)
. #SIM(start=$9452,stop=$9475,hl=$CF2A)
. #SCR$02,$00,$00,$20,$05,$4000,$5800(panel-messages)#POPS }
. UDGTABLE#
  $9452,$08 Fetch the screen address into #REGde, the height into #REGc, and the
. width into #REGb.
N $945A The width and the column are needed again for every row.
  $945A,$08 Keep copies of the width and the column in the shadow registers.
N $9462 Copy the image a row at a time.
@ $9462 label=Draw_PanelImage_Loop
  $9462,$06 Copy one row of the image.
N $9468 This row is finished, so get ready for the next one.
  $9468,$08 Go back to the first column.
  $9470,$01 Move down one pixel row on the screen.
  $9471,$04 Count this row, and jump back to #R$9462 until the image is
. finished.
  $9475,$01 Return.

c $9476 Clear Panel Image
@ $9476 label=Clear_PanelImage
D $9476 Clears the area of the screen which an image from #R$9452 covers.
R $9476 HL Address of the image
  $9476,$07 Fetch the screen address into #REGde, the height into #REGc, and the
. width into #REGb.
  $947D,$02 Keep copies of the column and the width.
  $947F,$01 Clear #REGa, ready to clear the image.
@ $9480 label=Clear_PanelImage_Loop
  $9480,$04 Clear one row of the image.
  $9484,$07 Move down one pixel row, and jump back to #R$9480 until it's all
. clear.
  $948B,$01 Return.

c $948C Print Digit
@ $948C label=Print_Digit
D $948C Prints a character from #R$CD80.
R $948C A Digit to print, or #N$0A and #N$0B for the two halves of the tank, or #N$0C for a space
R $948C BC Screen address to print at
R $948C O:BC Screen address of the next column
  $948C,$01 Stash #REGbc on the stack.
M $948D,$05 Multiply the digit by #N$08.
  $948D,$02,b$01 Keep only bits 0-3.
  $948F,$03
  $9492,$02 Point #REGde at the screen.
  $9494,$05 Point #REGhl at the image of the digit.
  $9499,$02 Set a counter for the #N$07 rows.
@ $949B label=Print_Digit_Loop
  $949B,$06 Copy the digit to the screen.
  $94A1,$02 Move on to the next column.
  $94A3,$01 Return.

u $94A4
S $94A4,$08

c $94AC Add Score
@ $94AC label=Add_Score
D $94AC Adds to the score, and awards an extra tank if it's high enough.
R $94AC B Number of thousands to add, in decimal
E $94AC Continue on to #R$94EC.
  $94AC,$03 Fetch *#R$FE76.
  $94AF,$06 Add to the last two digits of the score, and jump to #R$94BA if
. there's nothing to carry.
  $94B5,$05 Carry over to the other digits.
N $94BA See if the player has earned an extra tank.
@ $94BA label=Add_Score_TestExtraTank
  $94BA,$04 Fetch *#R$FEE6.
  $94BE,$01 Stash #REGhl on the stack.
  $94BF,$05 Jump to #R$94EB if the score hasn't reached *#R$FEE6 yet.
  $94C4,$07 Give the player another tank.
  $94CB,$08 Double the score needed for the next one.
  $94D3,$04 Jump to #R$94EB if there's no room to show another tank.
  $94D7,$0A Work out where to draw this tank. Each one is two columns wide.
  $94E1,$0A Draw both halves of the tank.
N $94EB Go on to print the score.
@ $94EB label=Add_Score_Finish
  $94EB,$01 Restore #REGhl from the stack.

c $94EC Print Score
@ $94EC label=Print_Score
D $94EC Stores the score and prints it, followed by three zeros. The screen
. address can be changed, so that this can also be used to print the high
. scores.
R $94EC HL Score in thousands, in decimal
  $94EC,$03 Store the result at *#R$FE76.
N $94EF The two bytes of this address are changed to print the high scores.
@ $94EF label=Print_Score_Address
  $94EF,$03 Set the screen address to print at.
  $94F2,$04 Jump to #R$9510 if the first two digits are both zero.
M $94F6,$06 Move the first digit into place.
  $94F6,$04
  $94FA,$02,b$01 Keep only bits 0-3.
  $94FC,$05 Print the first digit, unless it's a zero.
N $9501 Print the second digit, even if it's a zero.
@ $9501 label=Print_Score_SecondDigit
  $9501,$03 Fetch *#R$FE76(#N$FE77).
  $9504,$02,b$01 Keep only bits 0-3.
  $9506,$03 Call #R$948C.
  $9509,$03 Fetch the last two digits.
  $950C,$02,b$01 Keep only bits 4-7.
  $950E,$02 Jump to #R$9517.
N $9510 The first two digits aren't needed.
@ $9510 label=Print_Score_LastDigits
  $9510,$03 Fetch the last two digits.
M $9513,$04 Jump to #R$951E if the third digit is also zero.
  $9513,$02,b$01 Keep only bits 4-7.
  $9515,$02
N $9517 Print the third digit.
@ $9517 label=Print_Score_ThirdDigit
  $9517,$04 Move the third digit into place.
  $951B,$03 Call #R$948C.
N $951E Always print the last digit.
@ $951E label=Print_Score_FourthDigit
  $951E,$03 Fetch *#R$FE76.
  $9521,$02,b$01 Keep only bits 0-3.
  $9523,$03 Call #R$948C.
  $9526,$0C Print the three zeros on the end.
  $9532,$01 Return.

u $9533
S $9533,$05

c $9538 Pause Game
@ $9538 label=Pause_Game
D $9538 Used instead of drawing something which can't be seen, so that the game
. always runs at about the same speed.
R $9538 A Length of the pause
  $9538,$02 The length is replaced with zero straight away, so every pause is
. the same.
  $953A,$02 Set a counter for the number of times to pause.
N $953C Copying the start of the ROM onto itself does nothing except use up
. time.
@ $953C label=Pause_Game_Loop
  $953C,$0B Pause for a moment.
  $9547,$04 Jump back to #R$953C until the pause is over.
  $954B,$01 Return.

u $954C
S $954C,$1E

c $956A Initialise New Game
@ $956A label=Initialise_NewGame
D $956A Clears all of the game's variables, puts the obstacles in place, and
. draws the panel at the top of the screen.
E $956A Continue on to #R$977E.
N $956A Clear the variables which have to start at zero.
  $956A,$21 Write #N($0000,$04,$04) to:
. #LIST
. { *#R$FE6A }
. { *#R$FE6C }
. { *#R$FE76 }
. { *#R$FE78 }
. { *#R$FE72 }
. { *#R$FE7A }
. { *#R$FE68 }
. { *#R$FE54 }
. { *#R$FE50 }
. { *#R$FE6E }
. LIST#
  $958B,$06 Start with #N$03 tanks.
N $9591 Place the four obstacles in a square, with the player in the middle.
  $9591,$09 Write #N$4000 to:
. #LIST
. { *#R$FE9A }
. { *#R$FE9C }
. LIST#
  $959A,$09 Write #N$C000 to:
. #LIST
. { *#R$FE9E }
. { *#R$FEA0 }
. LIST#
  $95A3,$09 Write #N$C000 to:
. #LIST
. { *#R$FEA2 }
. { *#R$FEA4 }
. LIST#
  $95AC,$09 Write #N$4000 to:
. #LIST
. { *#R$FEA6 }
. { *#R$FE98 }
. LIST#
  $95B5,$03 Call #R$8000.
  $95B8,$06 Point *#R$FE2C at #R$6900.
N $95BE Get the radar ready, and then draw the two vertical lines which divide
. the panel.
  $95BE,$06 Point *#R$FE52 at #R$6300.
  $95C4,$06 Write #N($0040,$04,$04) to *#R$FEA8.
  $95CA,$04 Set the border to #INK$00.
  $95CE,$07 Set the number of rows and the pixel, and point #REGhl at the end of
. #R$F800's first third.
@ $95D5 label=Initialise_NewGame_LeftLine_Loop
  $95D5,$0C Draw one pixel of the left-hand line.
  $95E1,$02 Move up to the next row, and jump back to #R$95D5 until the line is
. done.
N $95E3 Now the line on the right.
  $95E3,$07 Set the number of rows and the pixel again.
@ $95EA label=Initialise_NewGame_RightLine_Loop
  $95EA,$0C Draw one pixel of the right-hand line.
  $95F6,$02 Move up to the next row, and jump back to #R$95EA until the line is
. done.
N $95F8 Draw a line across the screen, underneath the panel.
  $95F8,$07 Set the width, and point #REGhl at the last pixel row of the fifth
. character row.
@ $95FF label=Initialise_NewGame_PanelLine_Loop
  $95FF,$04 Draw the line.
N $9603 Set the colours. The panel is #COLOUR$43 and the view is #COLOUR$44.
  $9603,$09 Set up a copy covering the #N$05 character rows of the panel.
N $960C The demo changes this colour, so that the panel is hidden.
@ $960C label=Panel_Colour
  $960C,$04 Write #COLOUR$43 to the panel.
  $9610,$06 Add one to the colour to give #COLOUR($44), and write it to the rest
. of the screen.
  $9616,$06 Draw the "HIGH SCORE" heading.
  $961C,$06 Draw the "SCORE" heading.
  $9622,$06 The first extra tank is awarded at #N$25 thousand points.
  $9628,$05 Print the score, without adding anything to it.
N $962D Show the two tanks which are in reserve.
  $962D,$0D Draw the first tank.
  $963A,$0A Draw the second tank.
N $9644 Bring on the next enemy. This is also used whenever an enemy has been
. destroyed, or has destroyed the player.
@ $9644 label=Create_Enemy
  $9644,$04 Count this enemy.
  $9648,$05 Jump to #R$964E if the count is still in range.
  $964D,$01 Start counting from zero again.
@ $964E label=Create_Enemy_StoreCount
  $964E,$03 Store the result at *#R$FE72.
  $9651,$06 Reset the timer, and cancel the enemy's current move.
  $9657,$03 Store the result at *#R$FE68.
  $965A,$04 Keep a copy of the objects in #REGc.
M $965E,$05 Pick a random number between #N$00 and #N$7F.
  $965E,$02
  $9660,$02,b$01 Keep only bits 0-6.
  $9662,$01
  $9663,$0C Jump to #R$96AE if the player has at least #N$05 thousand points.
N $966F Beginners always face an ordinary tank, which appears somewhere in front
. of them.
M $966F,$08 Keep the saucer and the enemy's shell if they're there, and add a
. tank.
  $966F,$03
  $9672,$02,b$01 Set bit 7.
  $9674,$03
M $9677,$0A Pick a random distance for the tank.
  $9677,$01
  $9678,$02,b$01 Keep only bits 0-5.
  $967A,$02,b$01 Set bit 4.
  $967C,$05
M $9681,$0A Divide the distance by #N($04), so that the tank isn't too far to
. one side.
  $9681,$03
  $9684,$02,b$01 Keep only bits 2-7.
  $9686,$05
  $968B,$05 Pick a side at random.
@ $9690 label=Create_Enemy_StoreSideways
  $9690,$04 Store the sideways position of the tank.
  $9694,$03 Call #R$938A.
  $9697,$07 Turn the bearing into a direction.
M $969E,$0D Face the tank towards the player's side of the battlefield.
  $969E,$04
  $96A2,$02,b$01 Keep only bit 7.
  $96A4,$07
  $96AB,$03 Jump to #R$977E.
N $96AE Players with a few more points can face missiles too. The next enemy is
. three times as likely to be the same kind as the last one.
@ $96AE label=Create_Enemy_TestGoodPlayer
  $96AE,$09 Jump to #R$96D3 if the player has at least #N$25 thousand points.
M $96B7,$06 Jump to #R$96C8 if the last enemy wasn't a missile.
  $96B7,$01
  $96B8,$02,b$01 Keep only bit 4.
  $96BA,$03
N $96BD See #POKE(no_missiles,No Missiles).
  $96BD,$06 Jump to #R$972E three times out of four, to send another missile.
N $96C3 Send a tank instead.
  $96C3,$02 Pick a tank.
  $96C5,$03 Jump to #R$96E5.
N $96C8 The last enemy was a tank.
N $96C8 See #POKE(no_missiles,No Missiles).
@ $96C8 label=Create_Enemy_AfterTank
  $96C8,$06 Jump to #R$972E one time out of four, to send a missile.
N $96CE Send another tank.
  $96CE,$02 Pick a tank.
  $96D0,$03 Jump to #R$96E5.
N $96D3 Good players can face anything. Out of eight, there are three chances of
. a super tank, three of a missile, and two of an ordinary tank.
@ $96D3 label=Create_Enemy_GoodPlayer
  $96D3,$06 Jump to #R$96DE five times out of eight.
  $96D9,$02 Pick a super tank.
  $96DB,$03 Jump to #R$96E5.
N $96DE It's either a missile or a tank.
N $96DE See #POKE(no_missiles,No Missiles).
@ $96DE label=Create_Enemy_TankOrMissile
  $96DE,$05 Jump to #R$972E if it's a missile.
  $96E3,$02 Pick a tank.
N $96E5 Create the tank which was picked in #REGd.
@ $96E5 label=Create_Tank
  $96E5,$07 Keep the saucer and the enemy's shell if they're there, and add the
. tank.
M $96EC,$0A Pick a random sideways position.
  $96EC,$02
  $96EE,$02,b$01 Keep only bits 0-6.
  $96F0,$01
  $96F1,$02,b$01 Keep only bits 0-5.
  $96F3,$02,b$01 Set bit 4.
  $96F5,$01
  $96F6,$07 Pick a side at random.
@ $96FD label=Create_Tank_StoreSideways
  $96FD,$04 Store the sideways position of the tank.
M $9701,$0C Pick a random distance.
  $9701,$02
  $9703,$02,b$01 Keep only bits 0-6.
  $9705,$01
  $9706,$02,b$01 Keep only bits 0-5.
  $9708,$02,b$01 Set bit 4.
  $970A,$03
  $970D,$07 Pick at random whether the tank is in front of the player or behind
. them.
@ $9714 label=Create_Tank_SetDistance
  $9714,$01 Set the high byte of the distance.
  $9715,$04 Store the result at *#R$FE60.
  $9719,$03 Call #R$938A.
  $971C,$07 Turn the bearing into a direction.
  $9723,$08 Pick a new direction for the tank, using the last one.
  $972B,$03 Jump to #R$977E.
N $972E Create a missile.
@ $972E label=Create_Missile
M $972E,$0B Pick a random position, on either side of the player.
  $972E,$02
  $9730,$02,b$01 Keep only bits 0-3.
  $9732,$07
@ $9739 label=Create_Missile_StoreSideways
  $9739,$07 Store the sideways position of the missile.
  $9740,$06 Start the missile high up in the air.
  $9746,$09 Start the missile a long way off.
  $974F,$09 Count this missile. It can zigzag once for each of the missiles
. before it, so the first one always flies straight.
  $9758,$05 The missile starts off by falling.
  $975D,$04 Let the missile move straight away.
  $9761,$03 Fetch *#R$FE7C.
  $9764,$04 Fetch *#R$FE80.
  $9768,$03 Call #R$938A.
  $976B,$09 Point the missile at the player.
  $9774,$05 Set up the missile's flicker.
  $9779,$05 The missile is the only object, apart from the obstacles.

c $977E Play Game
@ $977E label=Play_Game
D $977E The main loop. Each time around this moves everything in the game, and
. draws one complete picture.
N $977E The player never moves. They're always at the centre of the world,
. looking straight ahead, and everything else is moved and turned around them.
. Every object has a sideways position and a distance, which are signed words,
. so the world wraps around at the edges.
E $977E The rest of the main loop is at #R$A122.
N $977E First, count how long this enemy has been around.
  $977E,$03 Fetch *#R$FE70.
N $9781 Turning the speaker on and off between the steps of this loop makes a
. rumble while the game is being played.
N $9781 #HTML(#AUDIO0(gameplay.wav)(#INCLUDE(Gameplay)))
  $9781,$04 Set the border to #INK($00), and turn the speaker on.
  $9785,$04 Add one to *#R$FE70.
  $9789,$08 Jump to #R$97A4 if the enemy hasn't been around for #N$0200 frames.
  $9791,$03 Fetch *#R$FE6E.
M $9794,$05 Jump to #R$97A4 if any enemy can be seen.
  $9794,$02,b$01 Keep only bits 4-7.
  $9796,$03
  $9799,$03 Fetch *#R$FE6A.
M $979C,$05 Jump to #R$97A4 if there's a missile already.
  $979C,$02,b$01 Keep only bit 4.
  $979E,$03
N $97A1 The player has taken too long to find the enemy, so send a missile
. instead.
N $97A1 See #POKE(no_missiles,No Missiles).
  $97A1,$03 Jump to #R$972E.
N $97A4 A saucer only appears while there's no enemy in view.
@ $97A4 label=Play_Game_TestSaucer
  $97A4,$03 Fetch *#R$FE6E.
M $97A7,$05 Jump to #R$97D6 if any enemy can be seen.
  $97A7,$02,b$01 Keep only bits 4-7.
  $97A9,$03
  $97AC,$03 Fetch *#R$FE6A.
M $97AF,$05 Jump to #R$97D6 if there's already a saucer or a missile.
  $97AF,$02,b$01 Keep only bits 4 and 5.
  $97B1,$03
  $97B4,$09 Put the saucer directly opposite the enemy, so that it isn't seen
. arriving.
  $97BD,$05 Pick a random sideways position.
M $97C2,$08 Add the saucer.
  $97C2,$03
  $97C5,$02,b$01 Set bit 5.
  $97C7,$03
M $97CA,$08 Cancel any explosion which is left over from the last saucer.
  $97CA,$03
  $97CD,$02,b$01 Keep only bits 0, 1, 2, 3, 4, 6 and 7.
  $97CF,$03
  $97D2,$04 Start from the first frame of its animation.
N $97D6 See if the player wants to fire.
@ $97D6 label=Play_Game_Fire
  $97D6,$07 Jump to #R$986F if fire hasn't been pressed.
  $97DD,$04 Fire has been dealt with.
  $97E1,$08 Jump to #R$986F if the player's last shell is still in the air.
M $97E9,$05 Add the player's shell.
  $97E9,$02,b$01 Set bit 3.
  $97EB,$03
  $97EE,$03 Fetch *#R$FE6E.
M $97F1,$07 Jump to #R$984D if there's no obstacle ahead, with the shell's
. longest flight in #REGh.
  $97F1,$02,b$01 Keep only bits 0 and 1.
  $97F3,$05
N $97F8 There's an obstacle in view, so see whether it's in the line of fire.
  $97F8,$07 Jump to #R$984B if the obstacle is completely to the left.
  $97FF,$07 Jump to #R$984B if the obstacle is completely to the right.
  $9806,$03 Fetch *#R$FE6E.
M $9809,$05 Jump to #R$984B if there's no obstacle.
  $9809,$02,b$01 Keep only bits 0 and 1.
  $980B,$03
  $980E,$05 Jump to #R$9823 if it's a pyramid.
N $9813 It's either the low block or a cube.
  $9813,$05 Jump to #R$984B if it's the low block, as the player can fire over
. it.
M $9818,$08 Set the length of the flight so that the shell stops at the
. obstacle.
  $9818,$03
  $981B,$02,b$01 Keep only bits 1-6.
  $981D,$03
  $9820,$03 Jump to #R$984D.
N $9823 Pyramids are narrower at the top, so only the middle of one stops a
. shell.
@ $9823 label=Play_Game_Fire_TestPyramid
  $9823,$11 Find a quarter of the width of the pyramid.
  $9834,$06 Jump to #R$984B if the shell passes the pyramid's left side.
  $983A,$06 Jump to #R$984B if the shell passes the pyramid's right side.
M $9840,$08 Set the length of the flight so that the shell stops at the pyramid.
  $9840,$03
  $9843,$02,b$01 Keep only bits 1-6.
  $9845,$03
  $9848,$03 Jump to #R$984D.
N $984B Nothing is in the way.
@ $984B label=Play_Game_Fire_NothingInWay
  $984B,$02 Use the longest flight.
N $984D Fire the shell from just in front of the player.
@ $984D label=Play_Game_Fire_FireShell
  $984D,$04 Set the length of the flight.
  $9851,$09 Start in the middle of the view.
  $985A,$0C Set the last two distances, so that the shell moves away from the
. player.
  $9866,$06 Face the shell away from the player.
N $986C #HTML(#AUDIO0(firing.wav)(#INCLUDE(Firing)))
  $986C,$03 Play the firing sound.
N $986F See if the enemy can fire.
@ $986F label=Play_Game_EnemyFire
  $986F,$03 Fetch *#R$FE6A.
  $9872,$05 Jump to #R$98C6 if the enemy's last shell is still in the air.
M $9877,$05 Jump to #R$98C6 if there isn't a tank.
  $9877,$02,b$01 Keep only bits 6 and 7.
  $9879,$03
  $987C,$07 Jump to #R$98C6 unless the tank is moving towards the player.
  $9883,$12 Jump to #R$98C6 if the tank isn't pointing at the player.
  $9895,$09 Point the shell in the same direction as the tank.
  $989E,$05 Set the length of the flight.
  $98A3,$0C Start the shell at the end of the tank's gun.
N $98AF #HTML(#AUDIO0(firing.wav)(#INCLUDE(Firing)))
  $98AF,$03 Play the firing sound.
  $98B2,$03 Fetch *#R$FE6A.
M $98B5,$05 Add the enemy's shell.
  $98B5,$02,b$01 Set bit 2.
  $98B7,$03
  $98BA,$0C Set the position before that as well, so that the shell moves in the
. right direction.
N $98C6 Move the tank.
@ $98C6 label=Play_Game_Tank
  $98C6,$03 Fetch *#R$FE6A.
M $98C9,$05 Jump to #R$9D0D if there isn't a tank.
  $98C9,$02,b$01 Keep only bits 6 and 7.
  $98CB,$03
  $98CE,$0B Jump to #R$98EB if the tank is too far to one side for the radar.
  $98D9,$0C Jump to #R$98EB if the tank is too far away for the radar.
  $98E5,$03 Show the tank on the radar.
  $98E8,$03 Jump to #R$98F4.
N $98EB The tank is out of range.
@ $98EB label=Play_Game_Tank_OutOfRange
  $98EB,$09 Move the radar's sweep, with just the player at the centre.
N $98F4 See if the tank is still making its last move.
@ $98F4 label=Play_Game_Tank_TestMove
  $98F4,$07 Jump to #R$99A5 if the last move has finished.
  $98FB,$04 Count down to the end of the move.
  $98FF,$04 Fetch the tank's current move.
M $9903,$05 Jump to #R$9948 if the tank isn't turning.
  $9903,$02,b$01 Keep only bits 3 and 4.
  $9905,$03
M $9908,$05 Jump to #R$992C if the tank's direction should go up.
  $9908,$02,b$01 Keep only bit 4.
  $990A,$03
N $990D Turn the tank by lowering its direction.
  $990D,$03 Fetch *#R$FE6A.
M $9910,$07 Jump to #R$9919 if this is an ordinary tank.
  $9910,$02,b$01 Keep only bit 7.
  $9912,$05
  $9917,$02 Super tanks turn twice as fast.
@ $9919 label=Play_Game_Tank_LowerDirection
  $9919,$09 Turn the tank, and jump to #R$9926 if there's nothing to borrow.
  $9922,$04 Keep the direction in range.
@ $9926 label=Play_Game_Tank_StoreLowered
  $9926,$03 Store the result at *#R$FE62.
  $9929,$03 Jump to #R$9948.
N $992C Turn the tank by raising its direction.
@ $992C label=Play_Game_Tank_TurnOtherWay
  $992C,$03 Fetch *#R$FE62.
  $992F,$03 Fetch *#R$FE6A.
M $9932,$07 Jump to #R$993B if this is an ordinary tank.
  $9932,$02
  $9934,$02,b$01 Keep only bit 7.
  $9936,$03
  $9939,$02 Super tanks turn twice as fast.
@ $993B label=Play_Game_Tank_RaiseDirection
  $993B,$06 Turn the tank, and jump to #R$9945 if there's nothing to carry.
  $9941,$04 Keep the direction in range.
@ $9945 label=Play_Game_Tank_StoreRaised
  $9945,$03 Store the result at *#R$FE62.
N $9948 Move the tank along the direction it's facing. The speed comes from the
. distance between two of its points when it was last drawn.
@ $9948 label=Play_Game_Tank_Drive
  $9948,$01 Fetch the tank's current move.
M $9949,$05 Jump to #R$997A if the tank is reversing.
  $9949,$02,b$01 Keep only bit 5.
  $994B,$03
  $994E,$12 Move the tank forwards, by changing its sideways position.
  $9960,$12 Do the same for its distance.
  $9972,$05 Jump to #R$9A04 if the tank should keep aiming at the player.
  $9977,$03 Jump to #R$9A3B.
N $997A The tank is reversing.
@ $997A label=Play_Game_Tank_Reverse
  $997A,$12 Move the tank backwards, by changing its sideways position.
  $998C,$16 Do the same for its distance.
  $99A2,$03 Jump to #R$9A3B.
N $99A5 The last move has finished, so pick another one.
@ $99A5 label=Play_Game_ChooseMove
  $99A5,$05 Jump to #R$9A04 if the tank is already coming for the player.
M $99AA,$05 Pick a random number between #N$00 and #N$3F.
  $99AA,$02
  $99AC,$02,b$01 Keep only bits 0-5.
  $99AE,$01
  $99AF,$08 Jump to #R$99D9 if this enemy has been around for at least #N$0100
. frames.
  $99B7,$09 Jump to #R$99D9 if a quarter of the timer isn't lower than the
. random number, so waiting makes an attack more likely.
M $99C0,$0A Move and turn at the same time, in a random direction.
  $99C0,$01
  $99C1,$02,b$01 Keep only bit 3.
  $99C3,$02
  $99C5,$02,b$01 Set bit 6.
  $99C7,$03
  $99CA,$0C Set the length of the move, which is #N$64 frames, less #N$04 for
. each enemy counted at *#R$FE72.
  $99D6,$03 Jump to #R$9A3B.
N $99D9 The enemy is getting impatient.
@ $99D9 label=Play_Game_ChooseMove_Impatient
  $99D9,$07 Jump to #R$99FA if this is an ordinary tank.
M $99E0,$06 Jump to #R$99FA three times out of four.
  $99E0,$01
  $99E1,$02,b$01 Keep only bits 3 and 4.
  $99E3,$03
  $99E6,$05 Drive straight ahead.
  $99EB,$0C Set the length of the move.
  $99F7,$03 Jump to #R$9A3B.
N $99FA Attack the player.
@ $99FA label=Play_Game_ChooseMove_Attack
  $99FA,$0A Come for the player, for as long as possible.
N $9A04 Compare the direction of the tank with the direction of the player.
@ $9A04 label=Play_Game_AimTank
  $9A04,$10 Jump to #R$9A24 if the direction needs to go up.
  $9A14,$03 Jump to #R$9A31 if the tank is already pointing at the player.
N $9A17 The direction needs to go down.
  $9A17,$03 Fetch *#R$FE66.
  $9A1A,$02,b$01 Keep only bit 7.
  $9A1C,$02,b$01 Turn by lowering the direction.
  $9A1E,$03 Store the result at *#R$FE66.
  $9A21,$03 Jump to #R$9A3B.
N $9A24 The direction needs to go up.
@ $9A24 label=Play_Game_AimTank_RaiseDirection
  $9A24,$03 Fetch *#R$FE66.
  $9A27,$02,b$01 Keep only bit 7.
  $9A29,$02,b$01 Turn by raising the direction.
  $9A2B,$03 Store the result at *#R$FE66.
  $9A2E,$03 Jump to #R$9A3B.
N $9A31 The tank is pointing at the player.
@ $9A31 label=Play_Game_AimTank_OnTarget
  $9A31,$03 Fetch *#R$FE66.
  $9A34,$02,b$01 Keep only bit 7.
  $9A36,$02,b$01 Drive straight ahead.
  $9A38,$03 Store the result at *#R$FE66.
N $9A3B Tell the player if the tank is close enough to be a danger.
@ $9A3B label=Play_Game_Messages
  $9A3B,$07 Check how far the tank is to one side.
  $9A42,$09 Jump to #R$9A57 if it's too far, with #REGhl pointing at the "ENEMY
. IN RANGE" image.
  $9A4B,$06 Jump to #R$9A57 if the tank is too far away.
  $9A51,$03 Draw the "ENEMY IN RANGE" image.
  $9A54,$03 Jump to #R$9A5A.
N $9A57 The tank isn't in range.
@ $9A57 label=Play_Game_Messages_NotInRange
  $9A57,$03 Remove the "ENEMY IN RANGE" image.
N $9A5A Make sure that the tank doesn't drive through the player, or through any
. of the obstacles.
@ $9A5A label=Play_Game_TestCollisions
  $9A5A,$0A Jump to #R$9A76 if the tank isn't close to the player.
  $9A64,$0A Jump to #R$9A76 if the tank is off to one side.
  $9A6E,$08 Reverse away while turning.
@ $9A76 label=Play_Game_TestFirstObstacle
  $9A76,$03 Fetch *#R$FE5E.
  $9A79,$04 Fetch *#R$FE60.
  $9A7D,$0D Store the bearing of the tank as a direction.
  $9A8A,$08 Fetch the high bytes of the tank's position into #REGb and #REGc.
  $9A92,$0B Jump to #R$9AA8 if the tank isn't level with the first obstacle.
  $9A9D,$0B Jump to #R$9AEA if the tank has hit the first obstacle.
@ $9AA8 label=Play_Game_TestSecondObstacle
  $9AA8,$0B Jump to #R$9ABE if the tank isn't level with the second obstacle.
  $9AB3,$0B Jump to #R$9AEA if the tank has hit the second obstacle.
@ $9ABE label=Play_Game_TestThirdObstacle
  $9ABE,$0B Jump to #R$9AD4 if the tank isn't level with the third obstacle.
  $9AC9,$0B Jump to #R$9AEA if the tank has hit the third obstacle.
@ $9AD4 label=Play_Game_TestFourthObstacle
  $9AD4,$0B Jump to #R$9AF2 if the tank isn't level with the fourth obstacle.
  $9ADF,$0B Jump to #R$9AF2 if the tank hasn't hit the fourth obstacle.
N $9AEA The tank has hit something.
@ $9AEA label=Play_Game_HitObstacle
  $9AEA,$08 Reverse away while turning.
N $9AF2 Tell the player which way to turn to find the tank.
@ $9AF2 label=Play_Game_ShowDirection
  $9AF2,$06 Remove the last message.
  $9AF8,$11 Jump to #R$9B28 if the tank is in front of the player.
  $9B09,$05 Jump to #R$9B14 if the tank isn't on the right.
  $9B0E,$03 Draw the "ENEMY TO RIGHT" image.
  $9B11,$03 Jump to #R$9B28.
N $9B14 The tank is either behind the player or on their left.
@ $9B14 label=Play_Game_BehindOrLeft
  $9B14,$05 Jump to #R$9B22 if the tank is on the left.
  $9B19,$06 Draw the "ENEMY TO REAR" image.
  $9B1F,$03 Jump to #R$9B28.
N $9B22 The tank is on the left.
@ $9B22 label=Play_Game_ToLeft
  $9B22,$06 Draw the "ENEMY TO LEFT" image.
N $9B28 Make a sound when the radar's sweep passes over the tank.
N $9B28 #HTML(#AUDIO0(radar.wav)(#INCLUDE(Radar)))
@ $9B28 label=Play_Game_TankSound
  $9B28,$04 Fetch the angle of the sweep.
  $9B2C,$0D Jump to #R$9B44 if the tank isn't near the sweep.
M $9B39,$08 Flip the value for the speaker, which makes the sound.
  $9B39,$03
  $9B3C,$02,b$01 Flip bits 3 and 4.
  $9B3E,$03
  $9B41,$03 Jump to #R$9B48.
N $9B44 The sweep isn't near the tank.
@ $9B44 label=Play_Game_TankSound_Off
  $9B44,$04 Turn the sound off.
N $9B48 Draw the tank.
@ $9B48 label=Play_Game_DrawTank
  $9B48,$07 Jump to #R$9B6C if this is a super tank.
  $9B4F,$02 An ordinary tank has #N$10 points.
  $9B51,$0C Use the points of the tank.
  $9B5D,$06 Point *#R$FE32 at #R$DCD2(#N$DCF2).
  $9B63,$06 Point *#R$FE36 at #R$DD82(#N$DDA2).
  $9B69,$03 Jump to #R$9B86.
N $9B6C This is a super tank.
@ $9B6C label=Play_Game_DrawTank_SuperTank
  $9B6C,$0C Use the points of the super tank.
  $9B78,$06 Point *#R$FE32 at #R$DCD2(#N$DCEA).
  $9B7E,$06 Point *#R$FE36 at #R$DD82(#N$DD9A).
  $9B84,$02 A super tank has #N$0C points.
N $9B86 Both kinds of tank are drawn from here.
@ $9B86 label=Play_Game_DrawTank_SetPosition
  $9B86,$06 Copy *#R$FE5E to *#R$FE4A.
  $9B8C,$06 Copy *#R$FE60 to *#R$FE4C.
  $9B92,$0C Halve the direction, and jump to #R$9BA7 if it's in the first half
. of the turn.
  $9B9E,$09 Use the mirror image for the other half, so the back of a tank is
. never seen.
@ $9BA7 label=Play_Game_DrawTank_TurnPoints
  $9BA7,$03 Turn the points to face the right way.
  $9BAA,$04 Set the border to #INK($00), and turn the speaker on.
  $9BAE,$07 Jump to #R$9C64 if this is a super tank.
  $9BB5,$14 Set where the heights are, and where the screen positions go. #REGa
. holds the number of points after the first four.
  $9BC9,$03 Work out where the points appear on the screen.
  $9BCC,$03 Set the border to #INK$00.
  $9BCF,$10 Jump to #R$9BF6 if the tank can be seen, and is close enough.
M $9BDF,$05 The tank can't be seen.
  $9BDF,$02,b$01 Keep only bits 0-6.
  $9BE1,$03
  $9BE4,$05 Pause, to make up for not drawing the tank.
  $9BE9,$0A Set the edges of the enemy so that it doesn't cover any of the
. landscape.
  $9BF3,$03 Jump to #R$9D0D.
N $9BF6 The tank can be seen.
@ $9BF6 label=Play_Game_DrawTank_Visible
  $9BF6,$0A Store the edges of the tank.
M $9C00,$08 The tank can be seen.
  $9C00,$03
  $9C03,$02,b$01 Set bit 7.
  $9C05,$03
  $9C08,$05 Jump to #R$9C17 if the left edge is on the right of the gunsight.
  $9C0D,$05 Jump to #R$9C17 if the right edge is on the left of the gunsight.
  $9C12,$05 The tank is in the gunsight.
N $9C17 Choose a list of lines, depending on which sides of the tank are facing
. the player. Leaving out the others hides anything that shouldn't be seen.
@ $9C17 label=Play_Game_DrawTank_ChooseLines
  $9C17,$0C Jump to #R$9C37 if the tank isn't facing to the right.
  $9C23,$08 Jump to #R$9C31 if the front can be seen as well.
  $9C2B,$03 Use the tank facing directly to the right.
  $9C2E,$03 Jump to #R$9C57.
N $9C31 The tank is facing partly to the right.
@ $9C31 label=Play_Game_DrawTank_FrontRight
  $9C31,$03 Use the tank facing forwards and to the right.
  $9C34,$03 Jump to #R$9C57.
N $9C37 The tank is facing forwards or to the left.
@ $9C37 label=Play_Game_DrawTank_FrontOrLeft
  $9C37,$09 Jump to #R$9C46 if the front can be seen.
  $9C40,$03 Use the tank facing directly to the left.
  $9C43,$03 Jump to #R$9C57.
N $9C46 The front can be seen, so check for the side as well.
@ $9C46 label=Play_Game_DrawTank_FrontVisible
  $9C46,$08 Jump to #R$9C54 if the side can be seen.
  $9C4E,$03 Use the tank facing the player.
  $9C51,$03 Jump to #R$9C57.
N $9C54 The tank is facing partly to the left.
@ $9C54 label=Play_Game_DrawTank_FrontLeft
  $9C54,$03 Use the tank facing forwards and to the left.
N $9C57 Draw the lines which were chosen.
@ $9C57 label=Play_Game_DrawTank_DrawLines
  $9C57,$03 Store the result at *#R$FE02.
  $9C5A,$04 Set the border to #INK($00), and turn the speaker on.
  $9C5E,$03 Call #R$805C.
  $9C61,$03 Jump to #R$9D0D.
N $9C64 This is a super tank.
@ $9C64 label=Play_Game_DrawSuperTank
  $9C64,$14 Set where the heights are, and where the screen positions go. #REGa
. holds the number of points after the first four.
  $9C78,$03 Work out where the points appear on the screen.
  $9C7B,$10 Jump to #R$9CA2 if the super tank can be seen, and is close enough.
M $9C8B,$05 The super tank can't be seen.
  $9C8B,$02,b$01 Keep only bits 0-5.
  $9C8D,$03
  $9C90,$05 Pause, to make up for not drawing it.
  $9C95,$0A Set the edges of the enemy so that it doesn't cover any of the
. landscape.
  $9C9F,$03 Jump to #R$9D0D.
N $9CA2 The super tank can be seen.
@ $9CA2 label=Play_Game_DrawSuperTank_Visible
  $9CA2,$0A Store the edges of the super tank.
M $9CAC,$08 The super tank can be seen.
  $9CAC,$03
  $9CAF,$02,b$01 Set bit 6.
  $9CB1,$03
  $9CB4,$05 Jump to #R$9CC3 if the left edge is on the right of the gunsight.
  $9CB9,$05 Jump to #R$9CC3 if the right edge is on the left of the gunsight.
  $9CBE,$05 The super tank is in the gunsight.
N $9CC3 Choose a list of lines, depending on which sides are facing the player.
@ $9CC3 label=Play_Game_DrawSuperTank_ChooseLines
  $9CC3,$0C Jump to #R$9CE3 if the super tank isn't facing to the right.
  $9CCF,$08 Jump to #R$9CDD if the front can be seen as well.
  $9CD7,$03 Use the super tank facing to the right.
  $9CDA,$03 Jump to #R$9D03.
N $9CDD The front makes no difference here.
@ $9CDD label=Play_Game_DrawSuperTank_Right
  $9CDD,$03 Use the super tank facing to the right.
  $9CE0,$03 Jump to #R$9D03.
N $9CE3 The super tank is facing forwards or to the left.
@ $9CE3 label=Play_Game_DrawSuperTank_FrontOrLeft
  $9CE3,$09 Jump to #R$9CF2 if the front can be seen.
  $9CEC,$03 Use the super tank facing to the left.
  $9CEF,$03 Jump to #R$9D03.
N $9CF2 The front can be seen, so check for the side as well.
@ $9CF2 label=Play_Game_DrawSuperTank_FrontVisible
  $9CF2,$08 Jump to #R$9D00 if the side can be seen.
  $9CFA,$03 Use the super tank facing the player.
  $9CFD,$03 Jump to #R$9D03.
N $9D00 The super tank is facing partly to the left.
@ $9D00 label=Play_Game_DrawSuperTank_Left
  $9D00,$03 Use the super tank facing to the left.
N $9D03 Draw the lines which were chosen.
@ $9D03 label=Play_Game_DrawSuperTank_DrawLines
  $9D03,$03 Store the result at *#R$FE02.
  $9D06,$04 Set the border to #INK($00), and turn the speaker on.
  $9D0A,$03 Call #R$805C.
N $9D0D Move the saucer.
@ $9D0D label=Play_Game_Saucer
  $9D0D,$03 Set the border to #INK$00.
  $9D10,$03 Fetch *#R$FE6A.
M $9D13,$05 Jump to #R$9E3D if there isn't a saucer.
  $9D13,$02,b$01 Keep only bit 5.
  $9D15,$03
M $9D18,$09 Move on to the next of the four frames of its animation.
  $9D18,$04
  $9D1C,$02,b$01 Keep only bits 0 and 1.
  $9D1E,$03
  $9D21,$07 Jump to #R$9D53 if it's time for the saucer to change its speed.
  $9D28,$04 Count down to the next change.
  $9D2C,$0B Move the saucer sideways.
  $9D37,$0D Work out the distance directly opposite the enemy, and jump to
. #R$9D46 unless this is too close to the player.
  $9D44,$02 Use a sensible distance instead.
@ $9D46 label=Play_Game_Saucer_TestBehind
  $9D46,$05 Jump to #R$9D4D if the saucer is in front of the player.
  $9D4B,$02 Put the saucer behind the player.
@ $9D4D label=Play_Game_Saucer_StoreDistance
  $9D4D,$03 Store the result at *#R$FE90.
  $9D50,$03 Jump to #R$9D75.
N $9D53 Pick a new speed for the saucer.
@ $9D53 label=Play_Game_Saucer_ChooseSpeed
  $9D53,$05 Set how long the saucer keeps this speed.
M $9D58,$0A Pick a random speed.
  $9D58,$04
  $9D5C,$02,b$01 Keep only bits 0-6.
  $9D5E,$04
M $9D62,$0A Jump to #R$9D72 if the saucer is to the right of the player.
  $9D62,$04
  $9D66,$02,b$01 Keep only bit 7.
  $9D68,$04
  $9D6C,$06 Make the speed negative.
@ $9D72 label=Play_Game_Saucer_StoreSpeed
  $9D72,$03 Store the result at *#R$FE96.
N $9D75 Build the saucer from the points for this frame. These don't need
. turning, as each frame has its own set.
@ $9D75 label=Play_Game_Saucer_BuildPoints
  $9D75,$0D Multiply the frame by #N$0C.
  $9D82,$04 Keep this offset on the stack.
  $9D86,$04 Point #REGhl at the end of this frame's sideways positions.
  $9D8A,$07 Point #REGsp at the end of the list of sideways positions.
  $9D91,$02 The saucer has #N$06 points.
  $9D93,$04 Fetch the sideways position of the saucer.
  $9D97,$05 Move the pointer to #REGbc, and keep the counter in the shadow
. registers.
@ $9D9B label=Play_Game_Saucer_Sideways_Loop
  $9D9C,$08 Add it to the next point, and store the result.
  $9DA4,$01 Switch to the shadow registers.
  $9DA5,$02 Decrease the counter by one and loop back to #R$9D9B until it
. reaches zero.
  $9DA7,$01 Switch to the shadow registers.
  $9DA8,$08 Remember where the sideways positions ended up.
  $9DB0,$01 Restore the offset of this frame.
  $9DB1,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $9DB5,$04 Point #REGhl at the end of this frame's forwards positions.
  $9DB9,$03 Point #REGsp at the end of the list of distances.
  $9DBC,$02 Set the number of points again.
  $9DBE,$04 Fetch the distance to the saucer.
  $9DC2,$05 Move the pointer to #REGbc, and keep the counter in the shadow
. registers.
@ $9DC6 label=Play_Game_Saucer_Forwards_Loop
  $9DC7,$08 Add it to the next point, and store the result.
  $9DCF,$01 Switch to the shadow registers.
  $9DD0,$02 Decrease the counter by one and loop back to #R$9DC6 until it
. reaches zero.
  $9DD2,$01 Switch to the shadow registers.
  $9DD3,$08 Remember where the distances ended up.
  $9DDB,$14 Set where the heights are, and where the screen positions go. #REGa
. holds the number of points after the first four.
  $9DEF,$03 Work out where the points appear on the screen.
  $9DF2,$04 Set the border to #INK($00), and turn the speaker on.
  $9DF6,$08 Jump to #R$9E1A if the saucer can be seen.
M $9DFE,$05 The saucer can't be seen.
  $9DFE,$02,b$01 Keep only bits 0, 1, 2, 3, 4, 6 and 7.
  $9E00,$03
M $9E03,$05 Jump to #R$9E12 if there's a tank which can be seen.
  $9E03,$02,b$01 Keep only bits 6 and 7.
  $9E05,$03
  $9E08,$0A Set the edges of the enemy so that it doesn't cover any of the
. landscape.
@ $9E12 label=Play_Game_Saucer_Pause
  $9E12,$05 Pause, to make up for not drawing the saucer.
  $9E17,$03 Jump to #R$A122.
N $9E1A The saucer is in view. Its edges are needed later, so that the landscape
. isn't drawn through it.
@ $9E1A label=Play_Game_Saucer_Visible
M $9E1A,$05 The saucer can be seen.
  $9E1A,$02,b$01 Set bit 5.
  $9E1C,$03
  $9E1F,$0C Store the edges of the saucer.
  $9E2B,$06 Point *#R$FE02 at #R$D338.
N $9E31 The sound is played twice: before the saucer is drawn, and again after.
N $9E31 #HTML(#AUDIO0(saucer.wav)(#INCLUDE(Saucer)))
  $9E31,$03 Play the saucer's sound.
  $9E34,$03 Call #R$805C.
  $9E37,$03 Play the saucer's sound again.
  $9E3A,$03 Jump to #R$A122.
N $9E3D Move the missile.
@ $9E3D label=Play_Game_Missile
  $9E3D,$04 Set the border to #INK($00), and turn the speaker on.
  $9E41,$03 Fetch *#R$FE6A.
M $9E44,$05 Jump to #R$A122 if there isn't a missile.
  $9E44,$02,b$01 Keep only bit 4.
  $9E46,$03
  $9E49,$08 Jump to #R$9E68 if the missile isn't falling.
  $9E51,$08 Jump to #R$9E61 if the missile hasn't reached the ground.
  $9E59,$03 Stop at ground level.
  $9E5C,$02 The missile has stopped falling.
  $9E5E,$03 Jump to #R$9E65.
N $9E61 The missile is still falling.
@ $9E61 label=Play_Game_Missile_Fall
  $9E61,$04 Move the missile down.
@ $9E65 label=Play_Game_Missile_StoreHeight
  $9E65,$03 Store the result at *#R$FE7E.
@ $9E68 label=Play_Game_Missile_TestClimbing
  $9E68,$05 Jump to #R$9E84 if the missile isn't climbing.
  $9E6D,$09 Jump to #R$9E7D if the missile isn't high enough yet.
  $9E76,$04 Stop climbing, and start to fall instead.
  $9E7A,$03 Jump to #R$9E84.
N $9E7D The missile is climbing over an obstacle.
@ $9E7D label=Play_Game_Missile_Climb
  $9E7D,$07 Move the missile up.
@ $9E84 label=Play_Game_Missile_TestDelay
  $9E84,$07 Jump to #R$9E8F if the missile can change direction.
  $9E8B,$01 Count down to the next change.
  $9E8C,$03 Jump to #R$9F12.
N $9E8F Carry on with a zigzag if the missile is in the middle of one.
@ $9E8F label=Play_Game_Missile_TestSwerve
  $9E8F,$05 Jump to #R$9EA5 if the missile didn't just swerve one way.
  $9E94,$04 The next change finishes the zigzag.
  $9E98,$0A Swerve back the other way.
  $9EA2,$03 Jump to #R$9F10.
N $9EA5 Check for the opposite swerve.
@ $9EA5 label=Play_Game_Missile_TestOppositeSwerve
  $9EA5,$05 Jump to #R$9EBB if the missile didn't just swerve the other way.
  $9EAA,$04 The next change finishes the zigzag.
  $9EAE,$0A Swerve back again.
  $9EB8,$03 Jump to #R$9F10.
N $9EBB See if a zigzag has just finished.
@ $9EBB label=Play_Game_Missile_TestZigzagOver
  $9EBB,$05 Jump to #R$9EC5 if the first kind of zigzag is over.
  $9EC0,$05 Jump to #R$9EE0 if there wasn't one of the second kind.
@ $9EC5 label=Play_Game_Missile_AimAtPlayer
  $9EC5,$08 Fetch the position of the missile.
  $9ECD,$03 Call #R$938A.
  $9ED0,$0C Point the missile back at the player.
  $9EDC,$04 The zigzag has finished.
@ $9EE0 label=Play_Game_Missile_StartZigzag
  $9EE0,$07 Jump to #R$9F10 one time out of four.
  $9EE7,$08 Jump to #R$9F10 if the missile has no zigzags left.
  $9EEF,$01 Use up one of the zigzags.
  $9EF0,$02,b$01 Keep only bit 4.
  $9EF2,$03 Jump to #R$9F04 to swerve one way or the other at random.
  $9EF5,$0C Start a zigzag by swerving one way.
  $9F01,$03 Jump to #R$9F10.
N $9F04 Swerve the other way instead.
@ $9F04 label=Play_Game_Missile_SwerveOppositeWay
  $9F04,$0C Start a zigzag by swerving the other way.
@ $9F10 label=Play_Game_Missile_SetDelay
  $9F10,$02 Set the delay until the next change.
N $9F12 Climb over the nearest obstacle if the missile is about to hit it.
@ $9F12 label=Play_Game_Missile_TestObstacle
  $9F12,$03 Store the result at *#R$FE7A.
  $9F15,$08 Fetch the position of the nearest obstacle.
  $9F1D,$0B Jump to #R$9F35 if the obstacle is off to one side.
  $9F28,$0B Jump to #R$9F35 if the missile isn't close to the obstacle.
  $9F33,$02 Start climbing.
@ $9F35 label=Play_Game_Missile_StoreState
  $9F35,$01 Fetch the new state of the missile.
  $9F36,$03 Store the result at *#R$FE84.
  $9F39,$03 Fetch *#R$FE7C.
  $9F3C,$04 Fetch *#R$FE80.
  $9F40,$03 Set the border to #INK$00.
  $9F43,$03 Show the missile on the radar.
  $9F46,$07 Jump to #R$9F58 if the missile is still in front of the player.
  $9F4D,$06 The missile has gone past, so keep it going in the same direction.
  $9F53,$05 Jump to #R$9644 for a new enemy if the missile is far enough behind.
@ $9F58 label=Play_Game_Missile_InRange
  $9F58,$06 Draw the "ENEMY IN RANGE" image.
  $9F5E,$06 Remove any message about where the enemy is.
  $9F64,$04 Set the border to #INK($00), and turn the speaker on.
  $9F68,$0B Jump to #R$9F7C if the missile isn't turning too far one way.
  $9F73,$06 Limit how far the missile can turn.
  $9F79,$03 Jump to #R$9F8D.
N $9F7C Check the other way too.
@ $9F7C label=Play_Game_Missile_TestOtherTurn
  $9F7C,$0B Jump to #R$9F8D if the missile isn't turning too far.
  $9F87,$06 Limit how far the missile can turn.
N $9F8D Make a sound when the radar's sweep passes over the missile.
N $9F8D #HTML(#AUDIO0(radar.wav)(#INCLUDE(Radar)))
@ $9F8D label=Play_Game_MissileSound
  $9F8D,$03 Fetch *#R$FE7C.
  $9F90,$04 Fetch *#R$FE80.
  $9F94,$03 Call #R$938A.
  $9F97,$0D Jump to #R$9FAF if the missile isn't near the sweep.
M $9FA4,$08 Flip the value for the speaker, which makes the sound.
  $9FA4,$03
  $9FA7,$02,b$01 Flip bits 3 and 4.
  $9FA9,$03
  $9FAC,$03 Jump to #R$9FB3.
N $9FAF The sweep isn't near the missile.
@ $9FAF label=Play_Game_MissileSound_Off
  $9FAF,$04 Turn the sound off.
N $9FB3 Draw the missile. It moves forwards by using one of its own points as
. its next position.
@ $9FB3 label=Play_Game_DrawMissile
  $9FB3,$06 Point *#R$FE42 at #R$D9C2.
  $9FB9,$06 Point *#R$FE46 at #R$DAB6.
  $9FBF,$06 Copy *#R$DCD2(#N$DD0A) to *#R$FE7C.
  $9FC5,$03 Store the result at *#R$FE4A.
  $9FC8,$06 Copy *#R$DD82(#N$DDBA) to *#R$FE80.
  $9FCE,$03 Store the result at *#R$FE4C.
  $9FD1,$06 Point *#R$FE32 at #R$DCD2(#N$DD18).
  $9FD7,$06 Set where the missile's points go.
  $9FDD,$10 Flicker, by switching between two directions which are next to each
. other.
  $9FED,$05 Turn the missile's #N$07 points to face the right way.
  $9FF2,$04 Set the border to #INK($00), and turn the speaker on.
  $9FF6,$0A Jump to #R$A00A if the missile isn't close to the player.
N $A000 See #POKE(immunity,Immunity).
  $A000,$0A Jump to #R$ADD4 if the missile has hit the player.
@ $A00A label=Play_Game_DrawMissile_SetPointers
  $A00A,$0C Set where the screen positions go.
  $A016,$11 Fetch the height of the missile, and set up its #N$07 points.
@ $A027 label=Play_Game_DrawMissile_Heights_Loop
  $A027,$01 Switch to the shadow registers.
  $A028,$08 Add the height to the next point, and store the result.
  $A030,$01 Switch to the shadow registers.
  $A031,$02 Decrease the counter by one and loop back to #R$A027 until it
. reaches zero.
  $A033,$01 Switch to the shadow registers.
  $A034,$08 Remember where the heights ended up.
  $A03C,$05 Work out where the points appear on the screen.
  $A041,$03 Set the border to #INK$00.
  $A044,$05 Jump to #R$A05F if the missile can be seen.
  $A049,$04 Nothing can be seen.
  $A04D,$05 Pause, to make up for not drawing the missile.
  $A052,$0A Set the edges of the enemy so that it doesn't cover any of the
. landscape.
  $A05C,$03 Jump to #R$A122.
N $A05F The missile can be seen.
@ $A05F label=Play_Game_DrawMissile_Visible
  $A05F,$0A Store the edges of the missile.
  $A069,$08 The missile is the only enemy which can be seen.
  $A071,$05 Jump to #R$A080 if the left edge is on the right of the gunsight.
  $A076,$05 Jump to #R$A080 if the right edge is on the left of the gunsight.
  $A07B,$05 The missile is in the gunsight.
N $A080 Choose a list of lines, depending on which sides are facing the player.
@ $A080 label=Play_Game_DrawMissile_ChooseLines
  $A080,$0C Jump to #R$A092 if the missile isn't facing to the right.
  $A08C,$03 Use the missile facing to the right.
  $A08F,$03 Jump to #R$A0A3.
N $A092 The missile is facing forwards or to the left.
@ $A092 label=Play_Game_DrawMissile_FrontOrLeft
  $A092,$08 Jump to #R$A0A0 if the missile is facing to the left.
  $A09A,$03 Use the missile facing the player.
  $A09D,$03 Jump to #R$A0A3.
N $A0A0 The missile is facing to the left.
@ $A0A0 label=Play_Game_DrawMissile_Left
  $A0A0,$03 Use the missile facing to the left.
N $A0A3 Draw the lines which were chosen.
@ $A0A3 label=Play_Game_DrawMissile_DrawLines
  $A0A3,$03 Store the result at *#R$FE02.
  $A0A6,$04 Set the border to #INK($00), and turn the speaker on.
  $A0AA,$03 Call #R$805C.
  $A0AD,$03 Jump to #R$A122.

c $A0B0 Play Firing Sound
@ $A0B0 label=Play_FiringSound
D $A0B0 Played whenever the player or an enemy fires a shell.
N $A0B0 #HTML(#AUDIO0(firing.wav)(#INCLUDE(Firing)))
  $A0B0,$04 Set the length of the sound, and start with the speaker off.
@ $A0B4 label=Play_FiringSound_Loop
  $A0B4,$02 Set a counter for the first delay.
  $A0B6,$02,b$01 Flip the speaker.
@ $A0B8 label=Play_FiringSound_FirstDelay
  $A0B8,$02 Wait.
@ $A0BA label=Play_FiringSound_SecondDelay
  $A0BA,$02 Wait again.
  $A0BC,$06 Send this to the speaker, and jump back to #R$A0B4 until the sound
. is finished.
  $A0C2,$01 Return.

c $A0C3 Play Saucer Sound
@ $A0C3 label=Play_SaucerSound
D $A0C3 Played while the saucer can be seen.
N $A0C3 #HTML(#AUDIO0(saucer.wav)(#INCLUDE(Saucer)))
  $A0C3,$04 Set the length of the sound, and start with the speaker off.
@ $A0C7 label=Play_SaucerSound_Loop
  $A0C7,$02 Set a counter for the first delay.
  $A0C9,$02,b$01 Flip the speaker.
@ $A0CB label=Play_SaucerSound_FirstDelay
  $A0CB,$02 Wait.
@ $A0CD label=Play_SaucerSound_SecondDelay
  $A0CD,$02 Wait for longer.
  $A0CF,$06 Send this to the speaker, and jump back to #R$A0C7 until the sound
. is finished.
  $A0D5,$01 Return.

u $A0D6
S $A0D6,$4C

c $A122 Play Game (Shells)
@ $A122 label=Play_Game_Shells
D $A122 The second half of the main loop. This carries on from #R$977E with the
. shells, the obstacles, the explosions and the player's own movement.
  $A122,$04 Set the border to #INK($00), and turn the speaker on.
  $A126,$03 Fetch *#R$FE6A.
M $A129,$05 Jump to #R$A37B if there aren't any shells in the air.
  $A129,$02,b$01 Keep only bits 2 and 3.
  $A12B,$03
M $A12E,$05 Jump to #R$A234 if the player's shell isn't in the air.
  $A12E,$02,b$01 Keep only bit 3.
  $A130,$03
  $A133,$07 Jump to #R$A155 if the player's shell hasn't finished its flight.
N $A13A The shell has reached the end of its flight, so make it burst.
  $A13A,$03 Fetch *#R$FE6A.
M $A13D,$05 Remove the player's shell.
  $A13D,$02,b$01 Keep only bits 0, 1, 2, 4, 5, 6 and 7.
  $A13F,$03
  $A142,$03 Fetch *#R$FE6E.
M $A145,$05 The shell can't be seen.
  $A145,$02,b$01 Keep only bits 0, 1, 2, 4, 5, 6 and 7.
  $A147,$03
  $A14A,$03 Fetch *#R$FE6C.
M $A14D,$05 Start the shell's explosion.
  $A14D,$02,b$01 Set bit 3.
  $A14F,$03
  $A152,$03 Jump to #R$A234.
N $A155 Move the player's shell. It moves by the same amount each time, which is
. worked out from its last two positions.
@ $A155 label=Play_Game_PlayerShell
  $A155,$03 Fetch *#R$FEAC.
  $A158,$04 Count down to the end of the flight.
  $A15C,$0F Move the shell sideways.
  $A16B,$0F Move the shell away from the player.
  $A17A,$03 Store the result at *#R$FE4C.
  $A17D,$06 Point *#R$FE42 at #R$D9D0.
  $A183,$06 Point *#R$FE46 at #R$DAC4.
  $A189,$06 Point *#R$FE32 at #R$DCD2(#N$DD20).
  $A18F,$06 Point *#R$FE36 at #R$DD82(#N$DDD0).
  $A195,$07 Fetch the direction of the shell.
  $A19C,$03 Set the border to #INK$00.
  $A19F,$05 Turn the shell's #N$04 points to face the right way.
  $A1A4,$04 Set the border to #INK($00), and turn the speaker on.
  $A1A8,$12 Set where the heights are, and where the screen positions go.
  $A1BA,$04 Work out where the points appear on the screen.
  $A1BE,$08 Jump to #R$A1D3 if the shell can be seen.
M $A1C6,$05 The shell can't be seen.
  $A1C6,$02,b$01 Keep only bits 0, 1, 2, 4, 5, 6 and 7.
  $A1C8,$03
  $A1CB,$05 Pause, to make up for not drawing the shell.
  $A1D0,$03 Jump to #R$A234.
N $A1D3 The shell can be seen, so check whether it's hit anything.
@ $A1D3 label=Play_Game_PlayerShell_Visible
M $A1D3,$05 The shell can be seen.
  $A1D3,$02,b$01 Set bit 3.
  $A1D5,$03
  $A1D8,$03 Set the border to #INK$00.
  $A1DB,$0E Find the middle of the shell.
  $A1E9,$09 Jump to #R$A22B if the shell is to the right of the enemy.
  $A1F2,$08 Jump to #R$A22B if the shell is to the left of the enemy.
N $A1FA The shell is lined up with an enemy, so compare the distances to find
. out which one.
  $A1FA,$03 Fetch *#R$FEAE.
  $A1FD,$04 Keep a copy of the objects in #REGc.
  $A201,$05 Jump to #R$A20F if there isn't a saucer.
  $A206,$09 Jump to #R$A934 if the shell has hit the saucer.
@ $A20F label=Play_Game_PlayerShell_TestMissile
  $A20F,$05 Jump to #R$A21D if there isn't a missile.
  $A214,$09 Jump to #R$AA0B if the shell has hit the missile.
@ $A21D label=Play_Game_PlayerShell_TestTank
M $A21D,$05 Jump to #R$A22B if there isn't a tank.
  $A21D,$02,b$01 Keep only bits 6 and 7.
  $A21F,$03
  $A222,$09 Jump to #R$A9AC if the shell has hit the tank.
N $A22B Nothing has been hit.
@ $A22B label=Play_Game_PlayerShell_Draw
  $A22B,$09 Draw the player's shell.
N $A234 Now the enemy's shell.
@ $A234 label=Play_Game_EnemyShell
  $A234,$04 Set the border to #INK($00), and turn the speaker on.
  $A238,$03 Fetch *#R$FE6A.
M $A23B,$05 Jump to #R$A37B if the enemy's shell isn't in the air.
  $A23B,$02,b$01 Keep only bit 2.
  $A23D,$03
  $A240,$07 Jump to #R$A25A if the shell hasn't finished its flight.
N $A247 The shell has reached the end of its flight, so make it burst.
  $A247,$03 Fetch *#R$FE6A.
M $A24A,$05 Remove the enemy's shell.
  $A24A,$02,b$01 Keep only bits 0, 1, 3, 4, 5, 6 and 7.
  $A24C,$03
  $A24F,$03 Fetch *#R$FE6C.
M $A252,$05 Start the shell's explosion.
  $A252,$02,b$01 Set bit 2.
  $A254,$03
  $A257,$03 Jump to #R$A37B.
N $A25A Move the enemy's shell, in the same way as the player's.
@ $A25A label=Play_Game_EnemyShell_Move
  $A25A,$07 Fetch the last two sideways positions.
  $A261,$04 Count down to the end of the flight.
  $A265,$0C Move the shell sideways.
  $A271,$0F Move the shell closer to the player.
  $A280,$03 Store the result at *#R$FE4C.
  $A283,$06 Point *#R$FE42 at #R$D9D0.
  $A289,$06 Point *#R$FE46 at #R$DAC4.
  $A28F,$06 Point *#R$FE32 at #R$DCD2(#N$DD28).
  $A295,$06 Point *#R$FE36 at #R$DD82(#N$DDD8).
  $A29B,$07 Fetch the direction of the shell.
  $A2A2,$03 Set the border to #INK$00.
  $A2A5,$05 Turn the shell's #N$04 points to face the right way.
  $A2AA,$04 Set the border to #INK($00), and turn the speaker on.
  $A2AE,$0A Jump to #R$A2C2 if the shell is off to one side of the player.
N $A2B8 See #POKE(immunity,Immunity).
  $A2B8,$0A Jump to #R$ADD4 if the shell has hit the player.
@ $A2C2 label=Play_Game_EnemyShell_SetPointers
  $A2C2,$12 Set where the heights are, and where the screen positions go.
  $A2D4,$04 Work out where the points appear on the screen.
  $A2D8,$08 Jump to #R$A2ED if the shell can be seen.
M $A2E0,$05 The shell can't be seen.
  $A2E0,$02,b$01 Keep only bits 0, 1, 3, 4, 5, 6 and 7.
  $A2E2,$03
  $A2E5,$05 Pause, to make up for not drawing the shell.
  $A2EA,$03 Jump to #R$A37B.
N $A2ED The shell can be seen, so check whether it's hit an obstacle.
@ $A2ED label=Play_Game_EnemyShell_Visible
M $A2ED,$05 The shell can be seen.
  $A2ED,$02,b$01 Set bit 2.
  $A2EF,$03
  $A2F2,$05 Jump to #R$A33E if the obstacle in view is the low block, or if
. there isn't one.
M $A2F7,$05 Jump to #R$A323 if the obstacle in view is a cube.
  $A2F7,$02,b$01 Keep only bit 0.
  $A2F9,$03
  $A2FC,$0E Find half of the width of the pyramid. Unlike the player's shells,
. the whole width stops this one.
  $A30A,$0B Jump to #R$A36F if the shell is on the left of the pyramid.
  $A315,$0B Jump to #R$A36F if the shell is on the right of the pyramid.
N $A320 The shell is lined up with the pyramid.
  $A320,$03 Jump to #R$A34D.
N $A323 The obstacle is a cube.
@ $A323 label=Play_Game_EnemyShell_TestCube
  $A323,$0C Jump to #R$A36F if the shell is on the right of the cube.
  $A32F,$0C Jump to #R$A36F if the shell is on the left of the cube.
N $A33B The shell is lined up with the cube.
  $A33B,$03 Jump to #R$A34D.
N $A33E Compare the real positions instead.
@ $A33E label=Play_Game_EnemyShell_TestPosition
  $A33E,$0F Jump to #R$A36F if the shell is off to one side of the obstacle.
@ $A34D label=Play_Game_EnemyShell_TestDistance
  $A34D,$0F Jump to #R$A36F if the shell isn't at the same distance as the
. obstacle.
N $A35C The obstacle has stopped the shell.
  $A35C,$03 Fetch *#R$FE6A.
M $A35F,$05 Remove the enemy's shell.
  $A35F,$02,b$01 Keep only bits 0, 1, 3, 4, 5, 6 and 7.
  $A361,$03
  $A364,$03 Fetch *#R$FE6C.
M $A367,$05 Start the shell's explosion.
  $A367,$02,b$01 Set bit 2.
  $A369,$03
  $A36C,$03 Jump to #R$A37B.
N $A36F Nothing has been hit. A hit on an enemy also ends up here, which draws
. the shell one last time.
@ $A36F label=Play_Game_EnemyShell_Draw
  $A36F,$03 Point #REGhl at #R$D488.
  $A372,$09 Draw the shell.
N $A37B Find the nearest obstacle which is in front of the player.
@ $A37B label=Play_Game_Obstacles
  $A37B,$04 Set the border to #INK($00), and turn the speaker on.
  $A37F,$07 Start with an obstacle which is too far away to see.
  $A386,$05 Start with no obstacle, but have the pyramid's lines ready.
  $A38B,$07 Jump to #R$A3AF if the first obstacle isn't close enough.
  $A392,$0A Jump to #R$A3AF if the first obstacle is off to one side.
  $A39C,$0D Use the first obstacle.
  $A3A9,$06 This is a cube.
@ $A3AF label=Play_Game_Obstacles_TestSecond
  $A3AF,$07 Jump to #R$A3D0 if the second obstacle isn't closer.
  $A3B6,$0A Jump to #R$A3D0 if the second obstacle is off to one side.
  $A3C0,$0B Use the second obstacle.
  $A3CB,$05 This is a cube too.
@ $A3D0 label=Play_Game_Obstacles_TestThird
  $A3D0,$07 Jump to #R$A3F1 if the third obstacle isn't closer.
  $A3D7,$0A Jump to #R$A3F1 if the third obstacle is off to one side.
  $A3E1,$0A Use the third obstacle.
  $A3EB,$06 This is a pyramid.
@ $A3F1 label=Play_Game_Obstacles_TestFourth
  $A3F1,$07 Jump to #R$A411 if the fourth obstacle isn't closer.
  $A3F8,$0A Jump to #R$A411 if the fourth obstacle is off to one side.
  $A402,$0A Use the fourth obstacle.
  $A40C,$05 This is the low block.
@ $A411 label=Play_Game_Obstacles_NearestFound
  $A411,$03 Set which lines to draw.
  $A414,$0A Set the edges so that nothing covers any of the landscape.
  $A41E,$05 Jump to #R$A5AE if there aren't any obstacles to draw.
  $A423,$0E Set where the obstacle is.
  $A431,$03 Fetch *#R$FE6A.
M $A434,$06 Store which kind of obstacle is in view.
  $A434,$02,b$01 Keep only bits 2-7.
  $A436,$04
N $A43A All of the obstacles share one direction. Nudge it when it's at an angle
. which would look wrong from this side.
  $A43A,$03 Start with no change to the direction.
  $A43D,$05 Jump to #R$A463 if the obstacle is to the right of the player.
  $A442,$0B Jump to #R$A458 if the direction is in the first half of the turn.
  $A44D,$05 Jump to #R$A47C if the angle is almost straight on.
  $A452,$03 Turn the obstacle by a quarter.
  $A455,$03 Jump to #R$A47C.
N $A458 The direction is in the first half of the turn.
@ $A458 label=Play_Game_Obstacles_LeftFirstHalf
  $A458,$05 Jump to #R$A47C if the angle doesn't need to change.
  $A45D,$03 Turn the obstacle back by a quarter.
  $A460,$03 Jump to #R$A47C.
N $A463 The obstacle is to the right of the player.
@ $A463 label=Play_Game_Obstacles_OnRight
  $A463,$0B Jump to #R$A474 if the direction is in the first half of the turn.
  $A46E,$03 Turn the obstacle by a quarter.
  $A471,$03 Jump to #R$A47C.
N $A474 The direction is in the first half of the turn.
@ $A474 label=Play_Game_Obstacles_RightFirstHalf
  $A474,$05 Jump to #R$A47C if the angle doesn't need to change.
  $A479,$03 Turn the obstacle back by a quarter.
@ $A47C label=Play_Game_Obstacles_StoreDirection
M $A47C,$0B Store the new direction, keeping it in range.
  $A47C,$05
  $A481,$02,b$01 Keep only bit 0.
  $A483,$04
  $A487,$06 Point *#R$FE42 at #R$D9D8.
  $A48D,$06 Point *#R$FE46 at #R$DACC.
  $A493,$06 Point *#R$FE32 at #R$DCD2(#N$DD36).
  $A499,$06 Point *#R$FE36 at #R$DD82(#N$DDE6).
  $A49F,$07 Fetch the direction of the obstacle.
  $A4A6,$05 Turn the obstacle's #N$07 points to face the right way.
  $A4AB,$12 Set where the heights are, and where the screen positions go.
  $A4BD,$05 Work out where the points appear on the screen.
  $A4C2,$08 Jump to #R$A4E1 if the obstacle can be seen.
M $A4CA,$05 There's no obstacle in view.
  $A4CA,$02,b$01 Keep only bits 2-7.
  $A4CC,$03
  $A4CF,$0A Set the edges so that nothing covers any of the landscape.
  $A4D9,$05 Pause, to make up for not drawing the obstacle.
  $A4DE,$03 Jump to #R$A5AE.
N $A4E1 The obstacle can be seen. The points are always those of the low block,
. so the other two shapes are made by moving them once they're on the screen.
@ $A4E1 label=Play_Game_Obstacles_Visible
  $A4E1,$02,b$01 Keep only bits 2-7.
  $A4E3,$01 Keep this in #REGc.
  $A4E4,$03 Fetch *#R$FE6A.
M $A4E7,$06 Store which kind of obstacle can be seen.
  $A4E7,$02,b$01 Keep only bits 0 and 1.
  $A4E9,$04
  $A4ED,$0C Store the edges of the obstacle.
  $A4F9,$05 Jump to #R$A576 if it's the low block.
  $A4FE,$05 Jump to #R$A526 if it's a cube.
  $A503,$0F Make the pyramid's point twice as high as the low block.
  $A512,$11 Move the point to halfway between two opposite corners.
  $A523,$03 Jump to #R$A576.
N $A526 Cubes are twice as high as the low block.
@ $A526 label=Play_Game_Obstacles_MakeCube
  $A526,$0F Make the first of the top corners twice as high.
  $A535,$0F Make the second of the top corners twice as high.
  $A544,$0F Make the last of the top corners twice as high.
  $A553,$03 The centre is #N$80 columns across.
  $A556,$04 Find the right edge of the cube.
  $A55A,$06 Jump to #R$A571 if the cube goes off the right of the view.
  $A560,$09 Jump to #R$A576 if the cube doesn't go off the left of the view.
  $A569,$05 Mark the left of the buffer, so that #R$8F53 knows that there's a
. cube in the way.
  $A56E,$03 Jump to #R$A576.
N $A571 The block goes off the right of the view.
@ $A571 label=Play_Game_Obstacles_OffRight
  $A571,$05 Mark the right of the buffer instead.
N $A576 Each kind of obstacle has three lists of lines, for the sides which are
. facing the player.
@ $A576 label=Play_Game_Obstacles_ChooseLines
  $A576,$0C Jump to #R$A596 if only the first side can be seen.
  $A582,$08 Jump to #R$A590 if both sides can be seen.
  $A58A,$03 Use the second list, for just the other side.
  $A58D,$03 Jump to #R$A59C.
N $A590 A corner is facing the player.
@ $A590 label=Play_Game_Obstacles_BothSides
  $A590,$03 Use the third list, for both sides.
  $A593,$03 Jump to #R$A59C.
N $A596 Only the first side is facing the player.
@ $A596 label=Play_Game_Obstacles_FirstSide
  $A596,$06 Use the first list. The value in #REGde isn't used.
@ $A59C label=Play_Game_Obstacles_ChooseObstacle
  $A59C,$08 Move on to the right list for this kind of obstacle.
  $A5A4,$03 Set the border to #INK$00.
  $A5A7,$03 Call #R$805C.
  $A5AA,$04 Set the border to #INK($00), and turn the speaker on.
N $A5AE Add everything else to the picture.
N $A5AE #UDGTABLE(default,centre)
. { =h Before the landscape is drawn }
. { #SCENE#VIEW$05,$13(view-objects)#POPS }
. UDGTABLE#
@ $A5AE label=Play_Game_DrawView
  $A5AE,$03 Find where the landscape can be copied quickly.
  $A5B1,$03 Find where the landscape has something in front of it.
  $A5B4,$03 Draw the easy parts of the landscape.
  $A5B7,$03 Draw the rest of the landscape.
  $A5BA,$03 Set the border to #INK$00.
  $A5BD,$07 Call #R$AA5D if there are any explosions.
  $A5C4,$05 Remove the mark from the left of the buffer.
  $A5C9,$05 Remove the mark from the right of the buffer.
N $A5CE #UDGTABLE(default,centre)
. { =h The finished picture }
. { #SCENE#SIM(start=$A5AE,stop=$A5CE)
. #VIEW$05,$13(view-finished)#POPS }
. UDGTABLE#
  $A5CE,$03 Show the finished picture.
  $A5D1,$0A Forget the enemy's edges, ready for the next picture.
N $A5DB Start the next picture by drawing the gunsight. It closes in when
. there's an enemy in it.
N $A5DB #UDGTABLE(default,centre,centre)
. { =h Normal | =h Enemy in the gunsight }
. { #PUSHS #SIM(start=$8000,stop=$805B)#SIM(start=$8C5E,stop=$8C84,sp=$FF00)
. #POKES$FE58,$00 #SIM(start=$A5DB,stop=$A675)
. #VIEW$07,$0B,$0B,$0A(gunsight-normal)
. | #SIM(start=$8C5E,stop=$8C84,sp=$FF00)
. #POKES$FE58,$01 #SIM(start=$A5DB,stop=$A675)
. #VIEW$07,$0B,$0B,$0A(gunsight-closed)#POPS }
. UDGTABLE#
  $A5DB,$07 Jump to #R$A625 if there's no enemy in the gunsight.
  $A5E2,$04 The gunsight only closes in for one picture at a time.
  $A5E6,$07 Point #REGhl at the top left corner of the gunsight.
@ $A5ED label=Play_Game_DrawView_DiagonalTopLeft_Loop
  $A5ED,$08 Draw a diagonal line which slopes inwards.
  $A5F5,$07 Point #REGhl at the top right corner.
@ $A5FC label=Play_Game_DrawView_DiagonalTopRight_Loop
  $A5FC,$08 Draw a diagonal line which slopes inwards.
  $A604,$07 Point #REGhl at the bottom left corner.
@ $A60B label=Play_Game_DrawView_DiagonalBottomLeft_Loop
  $A60B,$08 Draw a diagonal line which slopes inwards.
  $A613,$07 Point #REGhl at the bottom right corner.
@ $A61A label=Play_Game_DrawView_DiagonalBottomRight_Loop
  $A61A,$08 Draw a diagonal line which slopes inwards.
  $A622,$03 Jump to #R$A64D.
N $A625 There's no enemy in the gunsight, so all four corners are straight.
@ $A625 label=Play_Game_DrawView_StraightCorners
  $A625,$0A Draw the top left corner.
@ $A62A label=Play_Game_DrawView_StraightTopLeft_Loop
  $A62F,$0A Draw the bottom left corner.
@ $A634 label=Play_Game_DrawView_StraightBottomLeft_Loop
  $A639,$0A Draw the top right corner.
@ $A63E label=Play_Game_DrawView_StraightTopRight_Loop
  $A643,$0A Draw the bottom right corner.
@ $A648 label=Play_Game_DrawView_StraightBottomRight_Loop
N $A64D The rest of the gunsight is always the same.
@ $A64D label=Play_Game_DrawView_GunsightLines
  $A64D,$0B Draw the line across the top.
@ $A654 label=Play_Game_DrawView_TopLine_Loop
  $A658,$09 Draw the line across the bottom.
@ $A65D label=Play_Game_DrawView_BottomLine_Loop
  $A661,$0A Draw the line above the gunsight.
@ $A666 label=Play_Game_DrawView_LineAbove_Loop
  $A66B,$0A Draw the line below the gunsight.
@ $A670 label=Play_Game_DrawView_LineBelow_Loop
  $A675,$04 Set the border to #INK($00), and turn the speaker on.
  $A679,$07 Jump to #R$A685 if this is a real game.
  $A680,$01 Return.
N $A681 Unused. The demo returns above instead.
  $A681,$03 Jump to #R$A692.
N $A684 Unused.
  $A684,$01 Unused.
N $A685 Find out what the player wants to do.
@ $A685 label=Play_Game_Controls
  $A685,$03 Read the joystick.
  $A688,$01 Stash the joystick's movement on the stack.
  $A689,$04 Set the border to #INK$00.
  $A68D,$03 Read the keyboard.
  $A690,$02 Combine the two.
N $A692 Don't let the player drive through any of the obstacles.
@ $A692 label=Play_Game_Controls_StoreMovement
  $A692,$03 Store the result at *#R$FE56.
  $A695,$0A Jump to #R$A6B0 if the first obstacle isn't directly in front or
. behind.
  $A69F,$0A Jump to #R$A70C if the first obstacle is just behind, to stop the
. player from reversing.
  $A6A9,$07 Jump to #R$A70C if the first obstacle is just in front, to stop the
. player from moving forwards.
@ $A6B0 label=Play_Game_Controls_TestSecondObstacle
  $A6B0,$0A Jump to #R$A6CB if the second obstacle isn't directly in front or
. behind.
  $A6BA,$0A Jump to #R$A70C if the second obstacle is just behind.
  $A6C4,$07 Jump to #R$A70C if the second obstacle is just in front.
@ $A6CB label=Play_Game_Controls_TestThirdObstacle
  $A6CB,$0A Jump to #R$A6E6 if the third obstacle isn't directly in front or
. behind.
  $A6D5,$0A Jump to #R$A70C if the third obstacle is just behind.
  $A6DF,$07 Jump to #R$A70C if the third obstacle is just in front.
@ $A6E6 label=Play_Game_Controls_TestFourthObstacle
  $A6E6,$0A Jump to #R$A701 if the fourth obstacle isn't directly in front or
. behind.
  $A6F0,$0A Jump to #R$A70C if the fourth obstacle is just behind.
  $A6FA,$07 Jump to #R$A70C if the fourth obstacle is just in front.
@ $A701 label=Play_Game_Controls_NotBlocked
  $A701,$06 Remove the "MOTION OBSTRUCTED" image.
  $A707,$02 Allow any movement.
  $A709,$03 Jump to #R$A714.
N $A70C There's an obstacle in the way.
@ $A70C label=Play_Game_Controls_Blocked
  $A70C,$08 Draw the "MOTION OBSTRUCTED" image.
@ $A714 label=Play_Game_Controls_LimitMovement
  $A714,$07 Remove any movement which isn't allowed.
N $A71B Set up the player's turn. The landscape has #N$10 bytes in each column,
. so it scrolls by one or two columns.
  $A71B,$07 Jump to #R$A728 if the player isn't turning left. Otherwise, there's
. no turn yet.
  $A722,$06 Use the left turn, which scrolls the landscape by one column.
N $A728 The other three turns are checked in the same way.
@ $A728 label=Play_Game_ChooseTurn
  $A728,$04 Jump to #R$A732 if the player isn't turning right.
  $A72C,$06 Use the right turn, which scrolls the landscape by one column.
@ $A732 label=Play_Game_ChooseTurn_TestFastLeft
  $A732,$04 Jump to #R$A73C if the player isn't turning left quickly.
  $A736,$06 Use the fast left turn, which scrolls the landscape by two columns.
@ $A73C label=Play_Game_ChooseTurn_TestFastRight
  $A73C,$04 Jump to #R$A746 if the player isn't turning right quickly.
  $A740,$06 Use the fast right turn, which scrolls the landscape by two columns.
@ $A746 label=Play_Game_ChooseTurn_ScrollLandscape
  $A746,$04 Scroll the landscape.
  $A74A,$04 Store the result at *#R$FE5C.
  $A74E,$01 Keep a copy of the movement in #REGc.
  $A74F,$06 Jump to #R$A757 if the landscape hasn't gone past its end.
  $A755,$02 Go back to the start of the landscape.
@ $A757 label=Play_Game_ChooseTurn_TestLandscapeStart
  $A757,$05 Jump to #R$A75E if the landscape hasn't gone past its start.
  $A75C,$02 Go to the end of the landscape.
@ $A75E label=Play_Game_ChooseTurn_StoreLandscape
  $A75E,$03 Store the result at *#R$FE2C.
  $A761,$05 Jump to #R$A76C if the player isn't moving forwards.
  $A766,$03 Everything moves closer to the player.
  $A769,$03 Jump to #R$A774.
N $A76C The player isn't moving forwards.
@ $A76C label=Play_Game_TestBackwards
  $A76C,$05 Jump to #R$A7C8 if the player isn't moving backwards either.
  $A771,$03 Everything moves away from the player.
N $A774 Add this movement to the distance of every object.
@ $A774 label=Play_Game_MoveObjects
  $A774,$07 Move the first obstacle.
  $A77B,$07 Move the second obstacle.
  $A782,$07 Move the third obstacle.
  $A789,$07 Move the fourth obstacle.
  $A790,$07 Move the tank.
  $A797,$07 Move the saucer.
  $A79E,$07 Move the missile.
  $A7A5,$07 Move the wreckage.
  $A7AC,$0E Move the last two positions of the player's shell.
  $A7BA,$0E Move the last two positions of the enemy's shell.
N $A7C8 If the player is turning, then every object has to be turned too.
@ $A7C8 label=Play_Game_TurnObjects
  $A7C8,$01 Fetch the movement again.
M $A7C9,$05 Jump to #R$A911 if the player isn't turning.
  $A7C9,$02,b$01 Keep only bits 0-5.
  $A7CB,$03
  $A7CE,$19 Turn the first obstacle, along with the direction which all of the
. obstacles share.
  $A7E7,$04 Set the border to #INK($00), and turn the speaker on.
  $A7EB,$13 Turn the second obstacle.
  $A7FE,$13 Turn the third obstacle.
  $A811,$13 Turn the fourth obstacle.
  $A824,$03 Set the border to #INK$00.
  $A827,$03 Fetch *#R$FE6A.
M $A82A,$05 Jump to #R$A848 if there isn't a tank.
  $A82A,$02,b$01 Keep only bits 6 and 7.
  $A82C,$03
  $A82F,$19 Turn the tank.
@ $A848 label=Play_Game_TurnObjects_Missile
  $A848,$03 Fetch *#R$FE6A.
  $A84B,$05 Jump to #R$A871 if there isn't a missile.
  $A850,$0D Jump to #R$A889 if the missile is behind the player.
  $A85D,$11 Turn the missile.
  $A86E,$03 Jump to #R$A889.
N $A871 There isn't a missile, but there could be a saucer.
@ $A871 label=Play_Game_TurnObjects_Saucer
  $A871,$02,b$01 Keep only bit 5.
  $A873,$03 Jump to #R$A889 if there isn't a saucer.
  $A876,$13 Turn the saucer.
@ $A889 label=Play_Game_TurnObjects_PlayerShell
  $A889,$03 Fetch *#R$FE6A.
  $A88C,$02,b$01 Keep only bit 3.
  $A88E,$03 Jump to #R$A8C0 if the player's shell isn't in the air.
  $A891,$14 Fetch the last position of the shell, and stash how far it moved on
. the stack.
  $A8A5,$11 Turn the shell, using its last position.
  $A8B6,$0A Restore how far it moved, to work out the next position.
@ $A8C0 label=Play_Game_TurnObjects_EnemyShell
  $A8C0,$03 Fetch *#R$FE6A.
  $A8C3,$02,b$01 Keep only bit 2.
  $A8C5,$03 Jump to #R$A8F7 if the enemy's shell isn't in the air.
  $A8C8,$14 Fetch the last position of the shell, and stash how far it moved on
. the stack.
  $A8DC,$11 Turn the shell, using its last position.
  $A8ED,$0A Restore how far it moved, to work out the next position.
@ $A8F7 label=Play_Game_TurnObjects_Wreckage
  $A8F7,$07 Jump to #R$A911 if there aren't any explosions.
  $A8FE,$13 Turn the wreckage.
N $A911 See if the player wants to pause the game.
@ $A911 label=Play_Game_Pause
  $A911,$03 Set up the port for the row of keys from ENTER to H.
M $A914,$07 Jump to #R$A931 if H isn't being pressed.
  $A914,$02
  $A916,$02,b$01 Keep only bit 4.
  $A918,$03
M $A91B,$09 Jump to #R$B1F4 to abandon the game if CAPS SHIFT is being pressed
. as well.
  $A91B,$04
  $A91F,$02,b$01 Keep only bit 0.
  $A921,$03
  $A924,$03 Set up the port for the row of keys from A to G.
@ $A927 label=Play_Game_Pause_Loop
M $A927,$07 Jump to #R$A931 to carry on if S is being pressed.
  $A927,$02
  $A929,$02,b$01 Keep only bit 1.
  $A92B,$03
N $A92E The game is still paused.
  $A92E,$03 Jump to #R$A927.
N $A931 Go around the main loop again.
@ $A931 label=Play_Game_Continue
  $A931,$03 Jump to #R$977E.
N $A934 The player's shell has hit the saucer.
@ $A934 label=Play_Game_HitSaucer
  $A934,$03 Fetch *#R$FE6A.
M $A937,$05 Remove the saucer and the shell.
  $A937,$02,b$01 Keep only bits 0, 1, 2, 4, 6 and 7.
  $A939,$03
  $A93C,$05 Add #N$05 thousand points.
  $A941,$04 Set the border to #INK($00), and turn the speaker on.
  $A945,$03 Fetch *#R$FE6C.
M $A948,$05 Start the saucer's explosion.
  $A948,$02,b$01 Set bit 5.
  $A94A,$03
  $A94D,$0C Put the wreckage where the saucer was.
  $A959,$09 Set the number of points in each piece of wreckage.
  $A962,$06 Use the lines of the saucer's wreckage.
  $A968,$0C Use the points of the saucer's wreckage.
  $A974,$06 Use the heights of the saucer's wreckage.
N $A97A Set up the parts which are the same for every explosion.
@ $A97A label=Play_Game_StartExplosion
  $A97A,$06 Start at ground level.
  $A980,$06 The wreckage is thrown upwards to begin with.
  $A986,$1B All of the pieces start in the same place.
  $A9A1,$05 Set how long the explosion lasts.
  $A9A6,$03 Set the border to #INK$00.
  $A9A9,$03 Jump to #R$A36F.
N $A9AC The player's shell has hit the tank.
@ $A9AC label=Play_Game_HitTank
  $A9AC,$03 Fetch *#R$FE6A.
M $A9AF,$05 Jump to #R$A36F if the tank has gone.
  $A9AF,$02,b$01 Keep only bits 6 and 7.
  $A9B1,$03
  $A9B4,$05 Jump to #R$A9BB if it's an ordinary tank, which is worth #N$01
. thousand points.
  $A9B9,$02 A super tank is worth #N$03 thousand points.
@ $A9BB label=Play_Game_HitTank_AddScore
  $A9BB,$03 Add this to the score.
  $A9BE,$04 Set the border to #INK($00), and turn the speaker on.
  $A9C2,$03 Fetch *#R$FE6A.
M $A9C5,$05 Remove the tank and the shell.
  $A9C5,$02,b$01 Keep only bits 0, 1, 2, 4 and 5.
  $A9C7,$03
  $A9CA,$03 Fetch *#R$FE6C.
M $A9CD,$05 Start the tank's explosion.
  $A9CD,$02,b$01 Set bit 7.
  $A9CF,$03
  $A9D2,$0C Put the wreckage where the tank was.
  $A9DE,$0C Set the number of points in each piece of wreckage.
  $A9EA,$06 Use the lines of the tank's wreckage.
  $A9F0,$0C Use the points of the tank's wreckage.
  $A9FC,$06 Use the heights of the tank's wreckage.
  $AA02,$06 Start by facing in the same direction as the tank.
  $AA08,$03 Jump to #R$A97A.
N $AA0B The player's shell has hit the missile.
@ $AA0B label=Play_Game_HitMissile
  $AA0B,$03 Fetch *#R$FE6A.
M $AA0E,$05 Remove the missile and the shell.
  $AA0E,$02,b$01 Keep only bits 0, 1, 2, 5, 6 and 7.
  $AA10,$03
  $AA13,$04 Set the border to #INK($00), and turn the speaker on.
  $AA17,$03 Fetch *#R$FE6C.
M $AA1A,$05 Start the missile's explosion.
  $AA1A,$02,b$01 Set bit 4.
  $AA1C,$03
  $AA1F,$05 Add #N$02 thousand points.
  $AA24,$0C Put the wreckage where the missile was.
  $AA30,$0C Set the number of points in each piece of wreckage.
  $AA3C,$06 Use the lines of the missile's wreckage.
  $AA42,$0C Use the points of the missile's wreckage.
  $AA4E,$06 Use the heights of the missile's wreckage.
  $AA54,$06 Start by facing in the same direction as the missile.
  $AA5A,$03 Jump to #R$A97A.

c $AA5D Draw Explosions
@ $AA5D label=Draw_Explosions
D $AA5D Moves and draws the wreckage of whatever the player hit. It's made of
. four pieces, which spread out and spin as they rise and then fall.
R $AA5D A The explosions from *#R$FE6C
N $AA5D #UDGTABLE(default,centre)
. { =h A tank which has just been hit }
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE5E,$00,$07;$FE61,$38;$FE6A,$80;$FE6C,$80
. #SIM(start=$A9D2,stop=$A9A9,sp=$FF00)
. #FOR$01,$08||n|#SIM(start=$8C5E,stop=$8C84)
. #SIM(start=$A5C1,stop=$A5C4,a=$00,f=$00,sp=$FF00)||
. #VIEW$06,$09,$03,$19(explosion)#POPS }
. UDGTABLE#
  $AA5D,$02,b$01 Keep only bits 2 and 3.
  $AA5F,$03 Call #R$AC22 if a shell has burst.
  $AA62,$04 Set the border to #INK($00), and turn the speaker on.
  $AA66,$05 Return if there's no wreckage.
N $AA6B Spread the pieces out. Each one moves in a different direction.
  $AA6B,$03 Fetch the faster of the two speeds.
  $AA6E,$07 Move the third piece away from the player.
  $AA75,$07 Move the fourth piece to the right.
  $AA7C,$03 Fetch the slower speed.
  $AA7F,$07 Move the fourth piece away from the player.
  $AA86,$07 Move the first piece to the right.
  $AA8D,$03 Fetch the faster speed, in the opposite direction.
  $AA90,$07 Move the first piece towards the player.
  $AA97,$07 Move the second piece to the left.
  $AA9E,$03 Fetch the slower speed, in the opposite direction.
  $AAA1,$07 Move the second piece towards the player.
  $AAA8,$07 Move the third piece to the left.
N $AAAF Turn the wreckage, using the lists for whichever enemy was hit.
  $AAAF,$06 Copy *#R$FEDE to *#R$FE42.
  $AAB5,$06 Copy *#R$FEE0 to *#R$FE46.
  $AABB,$06 Point *#R$FE32 at #R$DCD2(#N$DD6E).
  $AAC1,$06 Point *#R$FE36 at #R$DD82(#N$DE1E).
  $AAC7,$0A Count down, and jump to #R$AC01 if the explosion is over.
  $AAD1,$0A Spin the wreckage.
  $AADB,$0A Add up the number of points in all four pieces.
  $AAE5,$02 Include the last two pieces.
  $AAE7,$06 Copy *#R$FECC to *#R$FE4A.
  $AAED,$06 Copy *#R$FED0 to *#R$FE4C.
  $AAF3,$0C Turn the points to face the right way.
  $AAFF,$03 Fetch *#R$FE6A.
M $AB02,$05 Jump to #R$AB13 if there's an enemy, as that keeps the radar moving.
  $AB02,$02,b$01 Keep only bits 4, 6 and 7.
  $AB04,$03
  $AB07,$09 Move the radar's sweep, with just the player at the centre.
  $AB10,$03 Set the border to #INK$00.
N $AB13 The four pieces are turned as one object, and then pulled apart.
@ $AB13 label=Draw_Explosions_SetPointers
  $AB13,$0C Set where the screen positions go.
  $AB1F,$07 Point #REGsp at the end of the sideways positions.
N $AB26 Move each piece away from the centre, starting with the sideways
. positions.
  $AB26,$0A Fetch how far the first piece has moved, and its number of points.
@ $AB30 label=Draw_Explosions_FirstSideways_Loop
  $AB30,$07 Move the first piece.
  $AB37,$05 Fetch how far the second piece has moved.
@ $AB3C label=Draw_Explosions_SecondSideways_Loop
  $AB3C,$07 Move the second piece.
  $AB43,$0A Fetch how far the third piece has moved, and its number of points.
@ $AB4D label=Draw_Explosions_ThirdSideways_Loop
  $AB4D,$07 Move the third piece.
  $AB54,$05 Fetch how far the fourth piece has moved.
@ $AB59 label=Draw_Explosions_FourthSideways_Loop
  $AB59,$07 Move the fourth piece.
N $AB60 Do the same for the distances.
  $AB60,$0D Fetch how far the first piece has moved, and its number of points.
@ $AB6D label=Draw_Explosions_FirstDistances_Loop
  $AB6D,$07 Move the first piece.
  $AB74,$05 Fetch how far the second piece has moved.
@ $AB79 label=Draw_Explosions_SecondDistances_Loop
  $AB79,$07 Move the second piece.
  $AB80,$0A Fetch how far the third piece has moved, and its number of points.
@ $AB8A label=Draw_Explosions_ThirdDistances_Loop
  $AB8A,$07 Move the third piece.
  $AB91,$05 Fetch how far the fourth piece has moved.
@ $AB96 label=Draw_Explosions_FourthDistances_Loop
  $AB96,$07 Move the fourth piece.
N $AB9D Move the wreckage up or down.
  $AB9D,$0B Gravity slows the wreckage as it rises, and then pulls it back down.
  $ABA8,$08 Change the height by this speed.
N $ABB0 Every point moves up or down by the same amount.
  $ABB0,$13 Point #REGsp at the end of the heights, and count the points in all
. four pieces.
  $ABC3,$04 Point #REGbc at the heights of the wreckage.
  $ABC7,$03 Keep the counter in the shadow registers.
@ $ABC9 label=Draw_Explosions_Heights_Loop
  $ABCA,$08 Add the height to the next point, and store the result.
  $ABD2,$01 Switch to the shadow registers.
  $ABD3,$02 Decrease the counter by one and loop back to #R$ABC9 until it
. reaches zero.
  $ABD5,$01 Switch to the shadow registers.
  $ABD6,$08 Remember where the heights ended up.
N $ABDE The points are ready, so draw them.
  $ABDE,$06 Copy *#R$FEDC to *#R$FE02.
  $ABE4,$03 Fetch *#R$FED8.
  $ABE7,$04 Set the border to #INK($00), and turn the speaker on.
  $ABEB,$07 Add up the number of points, without the first four.
  $ABF2,$05 Work out where the points appear on the screen.
  $ABF7,$03 Return if the wreckage can't be seen.
  $ABFA,$03 Draw the wreckage.
  $ABFD,$03 Set the border to #INK$00.
  $AC00,$01 Return.
N $AC01 The explosion is over.
@ $AC01 label=Draw_Explosions_Finished
  $AC01,$04 Write #N$00 to *#R$FED6.
M $AC05,$08 Jump to #R$AC12 unless it was the saucer which exploded.
  $AC05,$03
  $AC08,$02,b$01 Keep only bits 4, 6 and 7.
  $AC0A,$03
  $AC0D,$04 The explosions are finished.
  $AC11,$01 Return.
N $AC12 An enemy has been destroyed, so bring on another one.
@ $AC12 label=Draw_Explosions_RestoreEnemy
  $AC12,$08 Put the old enemy back, as #R$9644 needs to know what it was.
  $AC1A,$04 The explosions are finished.
  $AC1E,$01 Discard the return address, as this doesn't go back to the main
. loop.
  $AC1F,$03 Jump to #R$9644.
N $AC22 A shell has burst.
@ $AC22 label=Draw_ShellBurst
M $AC22,$05 Jump to #R$AC48 if it's the enemy's shell.
  $AC22,$02,b$01 Keep only bit 3.
  $AC24,$03
  $AC27,$03 Fetch *#R$FE6A.
M $AC2A,$05 Remove the player's shell.
  $AC2A,$02,b$01 Keep only bits 0, 1, 2, 4, 5, 6 and 7.
  $AC2C,$03
  $AC2F,$04 Set the border to #INK($00), and turn the speaker on.
  $AC33,$12 Use the position of the player's shell.
  $AC45,$03 Jump to #R$AC5A.
N $AC48 This is the enemy's shell.
@ $AC48 label=Draw_ShellBurst_EnemyShell
  $AC48,$12 Use the position of the enemy's shell.
N $AC5A Set up the burst, which is the same for both shells.
@ $AC5A label=Draw_ShellBurst_SetPointers
  $AC5A,$06 Point *#R$FE42 at #R$DA6A.
  $AC60,$03 Fetch *#R$FE6C.
M $AC63,$05 The burst only lasts for one picture.
  $AC63,$02,b$01 Keep only bits 4-7.
  $AC65,$03
  $AC68,$06 Point *#R$FE46 at #R$DB5E.
  $AC6E,$06 Point *#R$FE32 at #R$DD82.
  $AC74,$06 Point *#R$FE36 at #R$DE32.
  $AC7A,$02 The burst has #N$0A points.
  $AC7C,$06 Copy *#R$FEEE to *#R$FE4A.
  $AC82,$06 Copy *#R$FEF0 to *#R$FE4C.
  $AC88,$0A Turn the points to face the right way.
  $AC92,$03 Set the border to #INK$00.
  $AC95,$14 Set where the heights are, and where the screen positions go. #REGa
. holds the number of points after the first four.
N $ACA9 The burst is only drawn if the player can see it.
  $ACA9,$03 Work out where the points appear on the screen.
  $ACAC,$03 Return if the burst can't be seen.
  $ACAF,$06 Point *#R$FE02 at #R$D95C.
  $ACB5,$04 Set the border to #INK($00), and turn the speaker on.
  $ACB9,$03 Draw the burst.
  $ACBC,$03 Set the border to #INK$00.
  $ACBF,$01 Return.

u $ACC0
S $ACC0,$4C

c $AD0C Initialise Game
@ $AD0C label=Initialise_Game
D $AD0C Copies the default high scores into place, and then goes to the title
. screen.
  $AD0C,$01 Disable interrupts.
  $AD0D,$0B Copy #N($0024,$04,$04) bytes from #R$8CA0 to #R$F700.
  $AD18,$03 Jump to #R$B1F4.

u $AD1B
S $AD1B,$23

c $AD3E Read Joystick
@ $AD3E label=Read_Joystick
D $AD3E Reads a Kempston joystick. It gives the same movements as #R$9132, so
. that either can be used.
R $AD3E O:A Movement, or #N$00 if nothing is pressed
  $AD3E,$05 Read the joystick.
  $AD43,$02 Return if nothing is pressed.
  $AD45,$01 Keep a copy in #REGd.
  $AD46,$02,b$01 Keep only bits 5-7.
  $AD48,$03 Jump to #R$AD50 if this looks like a real joystick.
  $AD4B,$05 The top bits should always be zero, so there's no joystick
. connected. Remember this at *#R$F732.
@ $AD50 label=Read_Joystick_TestMissing
  $AD50,$08 Jump to #R$AD5A unless it's already known that there's no joystick.
  $AD58,$01 Report that nothing is pressed.
  $AD59,$01 Return.
N $AD5A There's a joystick.
@ $AD5A label=Read_Joystick_FindDirection
  $AD5A,$01 Fetch the copy of the joystick.
  $AD5B,$07 Jump to #R$AD69 if fire isn't pressed, with nothing to store in
. #REGd.
  $AD62,$02,b$01 Keep only bits 0-3.
  $AD64,$02 Set #REGd to show that fire is pressed.
  $AD66,$03 Jump to #R$ADBB if only fire is pressed.
@ $AD69 label=Read_Joystick_TestUpLeft
  $AD69,$05 Jump to #R$AD73 unless the joystick is pointing up and to the left.
  $AD6E,$02 Go forwards and turn left.
  $AD70,$03 Jump to #R$ADBB.
N $AD73 Check the next direction.
@ $AD73 label=Read_Joystick_TestUp
  $AD73,$05 Jump to #R$AD7D unless the joystick is pointing up.
  $AD78,$02 Go forwards.
  $AD7A,$03 Jump to #R$ADBB.
N $AD7D Check the next direction.
@ $AD7D label=Read_Joystick_TestUpRight
  $AD7D,$05 Jump to #R$AD87 unless the joystick is pointing up and to the right.
  $AD82,$02 Go forwards and turn right.
  $AD84,$03 Jump to #R$ADBB.
N $AD87 Check the next direction.
@ $AD87 label=Read_Joystick_TestRight
  $AD87,$05 Jump to #R$AD91 unless the joystick is pointing right.
  $AD8C,$02 Turn right quickly.
  $AD8E,$03 Jump to #R$ADBB.
N $AD91 Check the next direction.
@ $AD91 label=Read_Joystick_TestDownRight
  $AD91,$05 Jump to #R$AD9B unless the joystick is pointing down and to the
. right.
  $AD96,$02 Go backwards and turn right.
  $AD98,$03 Jump to #R$ADBB.
N $AD9B Check the next direction.
@ $AD9B label=Read_Joystick_TestDown
  $AD9B,$05 Jump to #R$ADA5 unless the joystick is pointing down.
  $ADA0,$02 Go backwards.
  $ADA2,$03 Jump to #R$ADBB.
N $ADA5 Check the next direction.
@ $ADA5 label=Read_Joystick_TestDownLeft
  $ADA5,$05 Jump to #R$ADAF unless the joystick is pointing down and to the
. left.
  $ADAA,$02 Go backwards and turn left.
  $ADAC,$03 Jump to #R$ADBB.
N $ADAF There's only one direction left.
@ $ADAF label=Read_Joystick_TestLeft
  $ADAF,$05 Jump to #R$ADB9 unless the joystick is pointing left.
  $ADB4,$02 Turn left quickly.
  $ADB6,$03 Jump to #R$ADBB.
N $ADB9 The joystick is giving a mixture which doesn't make sense.
@ $ADB9 label=Read_Joystick_NoDirection
  $ADB9,$01 Report that nothing is pressed.
  $ADBA,$01 Return.
N $ADBB A direction was found, so see to the fire button as well.
@ $ADBB label=Read_Joystick_AddFire
  $ADBB,$07 Add the fire button to *#R$FE54.
  $ADC2,$01 Return the movement.
  $ADC3,$01 Return.

u $ADC4
S $ADC4,$10

c $ADD4 Destroy Player
@ $ADD4 label=Destroy_Player
D $ADD4 Draws cracks across the view when the player has been hit, and takes one
. of their tanks away.
E $ADD4 Continue on to #R$B1F4.
  $ADD4,$05 Change #R$8C5E to a <code>RET</code>, so that the picture builds up
. instead of being cleared.
  $ADD9,$06 Write #R$CABC-#N$0208 to *#SKOOLKID$5C36(CHARS).
  $ADDF,$06 Point *#R$FE02 at #R$CC9C.
N $ADE5 Finish off the picture, with the first set of cracks on top.
  $ADE5,$09 Draw the clear parts of the landscape.
  $ADEE,$03 Draw the first set of cracks.
  $ADF1,$03 Draw the rest of the landscape.
  $ADF4,$03 Show the picture.
  $ADF7,$09 Move the radar's sweep.
  $AE00,$0B Pause. Copying the ROM onto itself does nothing except use up time.
N $AE0B #UDGTABLE(default,centre)
. { =h The first set of cracks }
. { #SCENE#SIM(start=$ADD4,stop=$AE0B)
. #SCR$02,$00,$05,$20,$13(hit-1)#POPS }
. UDGTABLE#
N $AE0B Add more cracks.
  $AE0B,$06 Point *#R$FE02 at #R$CC9C.
  $AE11,$09 Draw the first two sets of cracks, and show the picture.
  $AE1A,$09 Move the radar's sweep.
  $AE23,$0B Pause. Copying the ROM onto itself does nothing except use up time.
N $AE2E #UDGTABLE(default,centre)
. { =h The first two sets of cracks }
. { #SCENE#SIM(start=$ADD4,stop=$AE2E)
. #SCR$02,$00,$05,$20,$13(hit-2)#POPS }
. UDGTABLE#
N $AE2E Add the last of the cracks.
  $AE2E,$06 Point *#R$FE02 at #R$CC9C.
  $AE34,$09 Draw all three sets of cracks.
  $AE3D,$05 Put #R$8C5E back to how it was.
  $AE42,$03 Call #R$8C3C.
N $AE45 #UDGTABLE(default,centre)
. { =h All of the cracks }
. { #SCENE#SIM(start=$ADD4,stop=$AE45)
. #SCR$02,$00,$05,$20,$13(hit-3)#POPS }
. UDGTABLE#
N $AE45 Leave the cracks there for a while. The radar keeps moving.
  $AE45,$02 Set a counter for #N$14 frames of the radar.
@ $AE47 label=Destroy_Player_Pause_Loop
  $AE47,$01 Stash #REGbc on the stack.
  $AE48,$09 Move the radar's sweep.
  $AE51,$0A Pause. Copying the ROM onto itself does nothing except use up time.
  $AE5B,$03 Jump back to #R$AE47 until the time is up.
N $AE5E See #POKE(infinite_lives,Infinite Lives).
  $AE5E,$07 Take one tank away.
  $AE65,$03 Jump to #R$AE90 if there aren't any left.
  $AE68,$05 Jump to #R$AE81 if there are too many tanks to show them all.
  $AE6D,$0A Work out where the last tank is shown in the panel.
  $AE77,$0A Remove both halves of the tank.
@ $AE81 label=Destroy_Player_RemoveEnemies
  $AE81,$0C Remove every enemy.
  $AE8D,$03 Carry on with a new enemy.
N $AE90 The game is over, so make blood drip down the screen.
@ $AE90 label=Game_Over
  $AE90,$02 This value isn't used.
  $AE92,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $AE9D,$0D Draw a ragged edge along the top of the screen.
  $AEAA,$0D Write #COLOUR$42 to the top row of the screen.
  $AEB7,$0D Start all #N$20 of the drips just above the screen.
  $AEC4,$02 Set how many times to move the drips.
N $AEC6 #UDGTABLE(default,centre)
. { #SCENE#SIM(start=$ADD4,stop=$AE45)#SIM(start=$AE90,stop=$AEC6)
. #SIM(start=$AEC6,stop=$AF34)#SCR$02(*game-over-blood-1)
. #FOR$02,$19||@@|#FOR$01,$04//n/#SIM(start=$AF34,stop=$AF34)//
. #SCR$02(*game-over-blood-@@)||
. #ANIMATE$08,$19,$64(game-over-blood)#POPS }
. UDGTABLE#
@ $AEC6 label=Game_Over_Blood_Loop
  $AEC6,$03 Store the result at *#R$FE4E.
  $AEC9,$04 Start with the first drip.
N $AECD Move one drip down.
@ $AECD label=Game_Over_Drip_Loop
  $AECD,$09 Fetch how far down this drip is.
  $AED6,$03 Store the result at *#R$FE14.
  $AED9,$04 Fetch the speed of this drip.
  $AEDD,$05 Jump to #R$AF2B if this drip has already reached the bottom.
  $AEE2,$05 Point #REGhl at the end of this row in #R$F800.
N $AEE7 Fill in the column behind the drip.
@ $AEE7 label=Game_Over_FillColumn_Loop
  $AEE7,$0B Convert the row to a screen address.
  $AEF2,$03 Draw a solid row.
  $AEF5,$04 Move up one row, and jump to #R$AF2B if this is the top.
  $AEF9,$02 Decrease the counter by one and loop back to #R$AEE7 until it
. reaches zero.
N $AEFB Taper the end of the drip.
  $AEFB,$0B Convert the row to a screen address.
  $AF06,$03 Draw a narrower row.
  $AF09,$04 Move up one row, and jump to #R$AF2B if this is the top.
  $AF0D,$0A Convert the row to a screen address.
  $AF17,$03 Draw the tip of the drip.
M $AF1A,$0A Convert the screen address to an attribute address.
  $AF1A,$04
  $AF1E,$02,b$01 Keep only bits 0 and 1.
  $AF20,$04
  $AF24,$02 Write #COLOUR$42 to the attribute buffer.
  $AF26,$05 Store how far down the drip is now.
@ $AF2B label=Game_Over_Drip_Next
  $AF2B,$09 Move on to the next drip, and jump back to #R$AECD until all #N$20
. are done.
  $AF34,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $AF3F,$07 Jump back to #R$AEC6 until the drips have finished moving.
N $AF46 Print "GAME OVER".
  $AF46,$05 Point #REGhl at #R$CDE8, and set the number of characters.
@ $AF4B label=Game_Over_Message_Loop
  $AF4B,$09 Print the message.
N $AF54 #UDGTABLE(default,centre)
. { #TEXTSCREEN#SIM(start=$AE90,stop=$AF54,iy=$5C3A,sp=$FF00)
. #SCR$02(game-over)#POPS }
. UDGTABLE#
N $AF54 Give the player time to read it.
  $AF54,$02 Set a counter for #N$04 pauses.
@ $AF56 label=Game_Over_Pause_Loop
  $AF56,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $AF61,$04 Jump back to #R$AF56 until the time is up.
N $AF65 See if the score is good enough for the high score table.
  $AF65,$09 Point #REGhl at #R$F700, and fetch the score.
@ $AF6E label=Game_Over_FindPosition_Loop
  $AF6E,$04 Fetch the next high score.
  $AF72,$03 Store the result at *#R$FE14.
  $AF75,$0A Jump to #R$AF87 if the player has beaten it.
  $AF7F,$05 Move on to the next high score, and jump back to #R$AF6E until
. they've all been checked.
N $AF84 The score isn't high enough.
  $AF84,$03 Jump to #R$B1F4.
N $AF87 Make room in the table.
@ $AF87 label=Game_Over_MakeRoom
  $AF87,$07 Stash the score on the stack, and point at the end of the high
. scores.
  $AF8E,$06 Work out how many bytes have to move, and stash this on the stack.
  $AF94,$02 Move the lower scores down.
  $AF96,$06 Write the new score into the gap.
  $AF9C,$08 Move the initials down as well.
  $AFA4,$06 Start with three spaces.
  $AFAA,$04 Remember where the initials go.
  $AFAE,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $AFB9,$0D Clear the screen.
  $AFC6,$07 Write #COLOUR$44 to the whole attribute buffer.
N $AFCD Print the instructions, one letter at a time.
  $AFCD,$05 Point #REGhl at #R$CB9C, and set the number of characters.
@ $AFD2 label=Game_Over_Instructions_Loop
  $AFD2,$01 Fetch the next letter.
  $AFD3,$02 Stash #REGhl and #REGbc on the stack.
  $AFD5,$01 Print the letter.
  $AFD6,$0A Pause. Copying the ROM onto itself does nothing except use up time.
  $AFE0,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $AFE4,$02 Restore the counter and the message pointer from the stack.
  $AFE6,$02,b$01 Keep only bit 1.
  $AFE8,$03 Jump to #R$B0BC to start another game if S is being pressed.
  $AFEB,$03 Move on to the next letter, and jump back to #R$AFD2 until they've
. all been printed.
  $AFEE,$0D Draw three lines for the initials to go on.
  $AFFB,$06 Start with no initials.
  $B001,$07 Start with the first initial, showing an "A".
N $B008 #UDGTABLE(default,centre)
. { #TEXTSCREEN#SIM(start=$AFAE,stop=$B01D,iy=$5C3A,sp=$FF00)
. #SCR$02(enter-initials)#POPS }
. UDGTABLE#
N $B008 Let the player pick a letter.
@ $B008 label=Enter_Initials
  $B008,$06 Start a <code>PRINT AT</code>, for row #N$0F.
  $B00E,$09 Work out the column. The initials are two columns apart.
  $B017,$06 Print the current letter.
  $B01D,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B028,$04 Turn the speaker on. Nothing here turns it off again, so it only
. clicks the first time.
  $B02C,$04 Read the keyboard.
  $B030,$07 Read the joystick, and combine the two.
  $B037,$09 Jump to #R$B041 if the player isn't moving backwards.
  $B040,$01 Move back one letter.
@ $B041 label=Enter_Initials_TestForwards
  $B041,$05 Jump to #R$B047 if the player isn't moving forwards.
  $B046,$01 Move on one letter.
@ $B047 label=Enter_Initials_TestBeforeStart
  $B047,$06 Jump to #R$B04F unless this is before "A".
  $B04D,$02 Wrap around to the space, which comes after "Z".
@ $B04F label=Enter_Initials_TestAfterEnd
  $B04F,$05 Jump to #R$B056 unless this is after the space.
  $B054,$02 Wrap around to "A".
@ $B056 label=Enter_Initials_StoreLetter
  $B056,$05 Store the letter.
  $B05B,$01 Stash the letter on the stack.
  $B05C,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B060,$02,b$01 Keep only bit 1.
  $B062,$04 Restore the letter, and jump to #R$B0BC to start another game if S
. is being pressed.
  $B066,$07 Jump back to #R$B008 if fire hasn't been pressed.
  $B06D,$01 Move on to the next initial.
  $B06E,$04 Fire has been dealt with.
N $B072 Pack the letter into five bits, and add it to the others.
  $B072,$03 Fetch *#R$FE18.
  $B075,$07 Convert the letter to a number, and move it to the top of #REGa.
  $B07C,$0E Move the five bits into #REGhl.
  $B08A,$05 Start the next initial at "A".
  $B08F,$06 Jump to #R$B0A6 if all three initials have been entered.
  $B095,$04 Store the result at *#R$FE16.
  $B099,$03 Set up the port for the row of keys from 0 to 6.
@ $B09C label=Enter_Initials_WaitForRelease
M $B09C,$07 Jump back to #R$B09C until 0 has been released.
  $B09C,$02
  $B09E,$02,b$01 Keep only bit 0.
  $B0A0,$03
N $B0A3 Pick the next letter.
  $B0A3,$03 Jump to #R$B008.
N $B0A6 All three initials are in.
@ $B0A6 label=Enter_Initials_Complete
  $B0A6,$0A Jump to #R$B0B3 unless they're "JAS".
  $B0B0,$03 Change them to "MIK".
@ $B0B3 label=Enter_Initials_Store
  $B0B3,$06 Store the initials in the high score table.
  $B0B9,$03 Jump to #R$B14C.
N $B0BC Start a new game.
N $B0BC #HTML(#AUDIO0(tune.wav)(#INCLUDE(Tune)))
@ $B0BC label=Start_Game
  $B0BC,$03 Play the tune.
  $B0BF,$0D Clear the screen.
  $B0CC,$08 Pause. Copying the ROM onto itself does nothing except use up time.
  $B0D4,$03 This isn't the demo.
N $B0D7 Show the best score in the panel.
  $B0D7,$06 Print the high score in the panel instead of the player's score.
  $B0DD,$06 Copy *#R$F700 to *#R$FE76.
  $B0E3,$03 Call #R$94EC.
  $B0E6,$06 Change the address back for the player's score.
  $B0EC,$03 Jump to #R$956A.
N $B0EF Play the tune at #R$CA94. This uses the same method as the ROM's
. #SKOOLKID$03B5(BEEP) routine.
N $B0EF #HTML(#AUDIO0(tune.wav)(#INCLUDE(Tune)))
@ $B0EF label=Play_Tune
  $B0EF,$04 Store the stack pointer at *#R$FE00, as #REGsp is about to be used
. for something else.
  $B0F3,$03 Point #REGsp at the notes.
  $B0F6,$02 Set the number of notes.
@ $B0F8 label=Play_Tune_Loop
  $B0F8,$03 Store the result at *#R$FE4E.
  $B0FB,$02 Fetch the pitch and the length of this note.
M $B0FD,$11 Turn the bottom two bits of the pitch into the number of
. <code>NOP</code> instructions to run, for fine tuning.
  $B0FD,$06
  $B103,$02,b$01 Keep only bits 0 and 1.
  $B105,$09
  $B10E,$02 Start with the speaker off.
N $B110 This is where the fine tuning is.
@ $B110 label=Play_Tune_FineTune
  $B110,$05 Wait for a tiny amount of time.
@ $B115 label=Play_Tune_Delay
  $B115,$09 Wait for as long as the pitch needs.
M $B11E,$04 Flip the speaker.
  $B11E,$02,b$01 Flip bit 4.
  $B120,$02
  $B122,$06 Jump to #R$B131 if the wave is only half finished.
  $B128,$04 Jump to #R$B135 if the note is finished.
  $B12C,$03 Count this wave.
  $B12F,$02 Jump back to the fine tuning, to do the other half of the wave.
N $B131 Do the second half of the wave.
@ $B131 label=Play_Tune_SecondHalf
  $B131,$02 Fetch the pitch again.
  $B133,$02 Jump back to the fine tuning, to wait for the same length of time.
N $B135 The note is finished, so leave a gap before the next one.
@ $B135 label=Play_Tune_NoteFinished
  $B135,$03 Fetch *#R$FE4E.
  $B138,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B143,$04 Jump back to #R$B0F8 until every note has been played.
  $B147,$04 Restore the real stack pointer.
  $B14B,$01 Return.
N $B14C Show the high score table.
@ $B14C label=Print_HighScores
  $B14C,$0B Clear the screen, by copying the first byte into all of the others.
  $B157,$05 Point #REGhl at #R$CDFA, and set the number of characters.
@ $B15C label=Print_HighScores_Heading_Loop
  $B15C,$09 Print the heading.
N $B165 #UDGTABLE(default,centre)
. { =h The heading }
. { #TEXTSCREEN#SIM(start=$B14C,stop=$B165,iy=$5C3A,sp=$FF00)
. #SCR$02(high-scores-heading)#POPS }
. UDGTABLE#
  $B165,$02 Set a counter for the #N$08 entries.
  $B167,$02 Start at row #N$06.
  $B169,$03 Point #REGhl at the first set of initials.
N $B16C Print the initials. Each letter has to be unpacked from five bits.
@ $B16C label=Print_HighScores_Initials_Loop
  $B16C,$04 Fetch the initials.
  $B170,$04 Stash #REGhl, #REGbc, #REGde and #REGbc on the stack.
  $B174,$09 Move to the row for this entry, at column #N$0A.
  $B17D,$01 Restore #REGde from the stack.
M $B17E,$09 Print the first letter.
  $B17E,$04
  $B182,$02,b$01 Keep only bits 0-4.
  $B184,$03
  $B187,$01 Restore #REGde from the stack.
M $B188,$10 Print the second letter.
  $B188,$0B
  $B193,$02,b$01 Keep only bits 0-4.
  $B195,$03
  $B198,$01 Restore #REGde from the stack.
M $B199,$06 Print the third letter.
  $B199,$01
  $B19A,$02,b$01 Keep only bits 0-4.
  $B19C,$03
  $B19F,$02 Restore #REGbc and #REGhl from the stack.
  $B1A1,$04 Move down two rows, and jump back to #R$B16C until they're all done.
N $B1A5 #UDGTABLE(default,centre)
. { =h The initials }
. { #TEXTSCREEN#SIM(start=$B14C,stop=$B1A5,iy=$5C3A,sp=$FF00)
. #SCR$02(high-scores-initials)#POPS }
. UDGTABLE#
  $B1A5,$06 Start again for the scores, with the same counter and row.
N $B1AB Print the scores.
@ $B1AB label=Print_HighScores_Scores_Loop
  $B1AB,$04 Fetch the next score.
  $B1AF,$02 Stash #REGhl and #REGbc on the stack.
M $B1B1,$09 Work out the low byte of the screen address, for column #N$10.
  $B1B1,$04
  $B1B5,$02,b$01 Keep only bits 5-7.
  $B1B7,$02,b$01 Set bit 4.
  $B1B9,$01
M $B1BA,$06 Work out the high byte.
  $B1BA,$01
  $B1BB,$02,b$01 Keep only bits 3 and 4.
  $B1BD,$02,b$01 Set bit 6.
  $B1BF,$01
  $B1C0,$03 Change where the score is printed.
  $B1C3,$04 Store the result at *#R$FE76.
  $B1C7,$04 Print the score.
  $B1CB,$02 Restore #REGbc and #REGhl from the stack.
  $B1CD,$04 Move down two rows, and jump back to #R$B1AB until they're all done.
  $B1D1,$06 Change the address back for the player's score.
N $B1D7 #UDGTABLE(default,centre)
. { =h The scores }
. { #TEXTSCREEN#SIM(start=$B14C,stop=$B1D7,iy=$5C3A,sp=$FF00)
. #SCR$02(high-scores-finished)#POPS }
. UDGTABLE#
N $B1D7 Leave the table on the screen for a while.
  $B1D7,$02 Set a counter for #N$1A pauses.
@ $B1D9 label=Print_HighScores_Pause_Loop
  $B1D9,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B1E4,$01 Stash the counter on the stack.
  $B1E5,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B1E9,$02 Keep the keys in #REGc, and restore the counter from the stack.
  $B1EB,$05 Jump to #R$B0BC to start a game if S is being pressed.
  $B1F0,$04 Jump back to #R$B1D9 until the time is up.

c $B1F4 Display Title Screen
@ $B1F4 label=Display_TitleScreen
D $B1F4 Spins the QS logo into view above "QUICKSILVA PRESENTS", and then goes
. on to the title and the demo. The player can start a game at any time by
. pressing S.
  $B1F4,$05 FLASH: OFF.
  $B1F9,$06 BRIGHT: ON.
  $B1FF,$05 INVERSE: OFF.
  $B204,$05 OVER: OFF.
  $B209,$03 Create the lookup tables.
N $B20C Start with an empty screen, and with every variable set to zero.
  $B20C,$0D Clear the screen.
  $B219,$0D Write #COLOUR$44 to the whole attribute buffer.
  $B226,$0D Clear all of the variables from #R$FE00 to #R$FEF4(#N$FEFF).
N $B233 The text is printed using the game's own font.
  $B233,$06 Write #R$CABC-#N$0208 to *#SKOOLKID$5C36(CHARS).
N $B239 The logo starts in the distance, and flies towards the player.
  $B239,$06 Start the logo a long way off.
  $B23F,$09 Start the logo in the middle, facing forwards.
  $B248,$05 Set a counter for the #N$30 frames.
N $B24D Draw one frame of the logo.
@ $B24D label=Display_TitleScreen_Logo
  $B24D,$06 Point *#R$FE42 at #R$CA28.
  $B253,$06 Point *#R$FE46 at #R$CA5E.
  $B259,$08 Spin the logo.
  $B261,$0A Move the logo closer.
  $B26B,$06 Copy *#R$FE5E to *#R$FE4A.
  $B271,$06 Copy *#R$FE60 to *#R$FE4C.
N $B277 Turn the logo, and then work out where it appears.
  $B277,$06 Point *#R$FE32 at #R$DCD2(#N$DD06).
  $B27D,$06 Point *#R$FE36 at #R$DD82(#N$DDB6).
  $B283,$03 Fetch the angle and the number of points.
  $B286,$03 Turn the points. The logo's heights take the place of its sideways
. positions, so that it spins forwards instead of around.
  $B289,$06 Use the results as the heights.
  $B28F,$06 Use the logo's real sideways positions.
  $B295,$06 Point *#R$FE38 at #R$DE90(#N$DEC4).
  $B29B,$06 Point *#R$FE3A at #R$DEC8(#N$DEFC).
  $B2A1,$05 Work out where the points appear on the screen.
N $B2A6 The player can skip all of this.
  $B2A6,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B2AA,$02,b$01 Keep only bit 1.
  $B2AC,$03 Jump to #R$B0BC to start a game if S is being pressed.
N $B2AF Draw this frame, and show it.
  $B2AF,$09 Draw the logo.
  $B2B8,$03 Show the picture.
  $B2BB,$0A Count this frame, and jump back to #R$B24D until they're all done.
N $B2C5 #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$4000,$00,$1800;$5800,$44,$0300
. #SIM(start=$B239,stop=$B2C5,sp=$FF00)
. #SCR$02,$00,$05,$20,$13(logo-finished)#POPS }
. UDGTABLE#
N $B2C5 The logo has stopped moving, so print the text.
  $B2C5,$05 Point #REGhl at #R$CE12, and set the number of characters.
@ $B2CA label=Display_TitleScreen_Presents_Loop
  $B2CA,$09 Print "QUICKSILVA PRESENTS".
N $B2D3 #UDGTABLE(default,centre)
. { #TEXTSCREEN#SIM(start=$B239,stop=$B2D3,iy=$5C3A,sp=$FF00)
. #SCR$02(presents)#POPS }
. UDGTABLE#
  $B2D3,$02 Set how many times to go through the colours.
N $B2D5 Go through the colours in one direction, from #INK$04 to #INK$07.
@ $B2D5 label=Cycle_Colours
  $B2D5,$09 Move on to the next colour, and jump to #R$B2F5 if that was the last
. one.
  $B2DE,$08 Set the whole screen to this colour.
  $B2E6,$01 Stash the counter on the stack.
  $B2E7,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B2EB,$02 Keep the keys in #REGc, and restore the counter from the stack.
  $B2ED,$05 Jump to #R$B0BC to start a game if S is being pressed.
  $B2F2,$03 Jump to #R$B2D5.

c $B2F5 Display Game Title
@ $B2F5 label=Display_GameTitle
D $B2F5 Goes back through the colours, dissolves the logo, and then flies the
. two words of the game's title into place.
  $B2F5,$01 Step back from the last colour, as it went too far.
@ $B2F6 label=Display_GameTitle_ColoursBack_Loop
  $B2F6,$09 Move back to the previous colour, and jump to #R$B30A if that was
. the last one.
  $B2FF,$08 Set the whole screen to this colour.
  $B307,$03 Jump to #R$B2F6.
N $B30A The colours have gone all the way there and back.
@ $B30A label=Display_GameTitle_ColoursDone
  $B30A,$01 Undo the last step.
  $B30B,$04 Count this, and jump back to #R$B2D5 if there are more to do.
  $B30F,$0D Write #COLOUR$44 to the whole attribute buffer.
N $B31C Dissolve the bottom two thirds of the screen, by moving every other byte
. in the opposite direction.
N $B31C #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$4000,$00,$1800;$5800,$44,$0300
. #SIM(start=$B239,stop=$B2C5,sp=$FF00)
. #SCR$02,$00,$05,$20,$13(*dissolve-1)
. #FOR$02,$09||@@|#SIM(start=#IF(@@==$02)($B31C,$B33F),stop=$B33F)
. #SCR$02,$00,$05,$20,$13(*dissolve-@@)||
. #ANIMATE$0A,$09,$32(dissolve)#POPS }
. UDGTABLE#
  $B31C,$02 Set a counter for the #N$08 pixels in a byte.
@ $B31E label=Display_GameTitle_Dissolve_Loop
  $B31E,$03 Start from the end of the screen.
@ $B321 label=Display_GameTitle_MovePixels_Loop
  $B321,$13 Move the pixels, and jump back to #R$B321 until this part of the
. screen is finished.
  $B334,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B33F,$04 Jump back to #R$B31E until everything has gone.
N $B343 The screen is clear, so bring on the title.
  $B343,$03 Jump to #R$B3FB.
N $B346 Draw one frame of the title. The two words are separate models, which
. can move on their own.
@ $B346 label=Draw_GameTitle
  $B346,$06 Point *#R$FE42 at #R$C7B0.
  $B34C,$06 Point *#R$FE46 at #R$CA5E.
  $B352,$06 Copy *#R$FE5E to *#R$FE4A.
  $B358,$06 Copy *#R$FE60 to *#R$FE4C.
  $B35E,$06 Point *#R$FE32 at #R$DCD2(#N$DD06).
  $B364,$06 Point *#R$FE36 at #R$DD82(#N$DDB6).
  $B36A,$04 Fetch the angle of the first word.
  $B36E,$05 Turn the points of "BATTLE".
  $B373,$06 Use the results as the heights.
  $B379,$06 Use the real sideways positions.
  $B37F,$06 Point *#R$FE38 at #R$DE90(#N$DEC4).
  $B385,$06 Point *#R$FE3A at #R$DEC8(#N$DEFC).
  $B38B,$05 Work out where the points appear on the screen.
  $B390,$03 Return if it can't be seen.
  $B393,$09 Draw "BATTLE".
N $B39C #UDGTABLE(default,centre)
. { =h The first word }
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$4000,$00,$1800;$5800,$44,$0300
. #SIM(start=$B3FB,stop=$B47A,sp=$FF00)
. #SIM(start=$B346,stop=$B39C)#VIEW$05,$13(title-battle)#POPS }
. UDGTABLE#
  $B39C,$06 Point *#R$FE42 at #R$C7E4.
  $B3A2,$06 Point *#R$FE46 at #R$CA5E.
  $B3A8,$06 Copy *#R$FE8E to *#R$FE4A.
  $B3AE,$06 Copy *#R$FE90 to *#R$FE4C.
  $B3B4,$06 Point *#R$FE32 at #R$DCD2(#N$DD00).
  $B3BA,$06 Point *#R$FE36 at #R$DD82(#N$DDB0).
  $B3C0,$04 Fetch the angle of the second word.
  $B3C4,$05 Turn the points of "ZONE".
  $B3C9,$06 Use the results as the heights.
  $B3CF,$06 Use the real sideways positions.
  $B3D5,$06 Point *#R$FE38 at #R$DE90(#N$DEBE).
  $B3DB,$06 Point *#R$FE3A at #R$DEC8(#N$DEF6).
  $B3E1,$05 Work out where the points appear on the screen.
  $B3E6,$03 Return if it can't be seen.
  $B3E9,$03 Draw "ZONE". Its lines come straight after the ones which have just
. been drawn.
N $B3EC #UDGTABLE(default,centre)
. { =h Both words }
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$4000,$00,$1800;$5800,$44,$0300
. #SIM(start=$B3FB,stop=$B47A,sp=$FF00)
. #SIM(start=$B346,stop=$B3EC)#VIEW$05,$13(title-both)#POPS }
. UDGTABLE#
  $B3EC,$03 Show the picture.
  $B3EF,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
M $B3F3,$03 Return if S isn't being pressed.
  $B3F3,$02,b$01 Keep only bit 1.
  $B3F5,$01
  $B3F6,$02 Discard the return address and the counter.
  $B3F8,$03 Jump to #R$B0BC.
N $B3FB Set up the title's animation.
@ $B3FB label=Animate_GameTitle
  $B3FB,$09 Put both words in the middle.
  $B404,$09 Start with the two words at different angles.
  $B40D,$09 Start with both words right in front of the player.
N $B416 First, both words spin away into the distance.
  $B416,$02 Set a counter for #N$18 frames.
@ $B418 label=Animate_GameTitle_SpinAway_Loop
  $B418,$08 Spin the first word.
  $B420,$05 Spin the second word.
  $B425,$0D Move both words further away.
  $B432,$01 Stash #REGbc on the stack.
  $B433,$03 Call #R$B346.
  $B436,$03 Restore the counter, and jump back to #R$B418 until this part is
. finished.
N $B439 Next, they spin without moving.
  $B439,$02 Set a counter for #N$08 frames.
@ $B43B label=Animate_GameTitle_Spin_Loop
  $B43B,$08 Spin the first word.
  $B443,$05 Spin the second word.
  $B448,$01 Stash #REGbc on the stack.
  $B449,$03 Call #R$B346.
  $B44C,$03 Restore the counter, and jump back to #R$B43B until this part is
. finished.
N $B44F Now they move apart, so that one is above the other.
  $B44F,$02 Set a counter for #N$10 frames.
@ $B451 label=Animate_GameTitle_MoveApart_Loop
  $B451,$08 Spin the first word.
  $B459,$08 Spin the second word, but more slowly.
  $B461,$08 Move the first word up.
  $B469,$0A Move the second word down.
  $B473,$01 Stash #REGbc on the stack.
  $B474,$03 Call #R$B346.
  $B477,$03 Restore the counter, and jump back to #R$B451 until this part is
. finished.
  $B47A,$0F Pause for a while. Copying the ROM onto itself does nothing except
. use up time.
  $B489,$03 Jump to #R$B4B2.
N $B48C Print the credits.
N $B48C #UDGTABLE(default,centre)
. { #TEXTSCREEN#SIM(start=$B48C,stop=$B4B1,iy=$5C3A,sp=$FF00)
. #SCR$02(credits)#POPS }
. UDGTABLE#
@ $B48C label=Print_Credits
  $B48C,$05 Point #REGhl at #R$C5DA, and set the number of characters.
@ $B491 label=Print_Credits_Loop
  $B491,$09 Print the text.
  $B49A,$17 Print the year, "1984", using the digits from the panel.
  $B4B1,$01 Return.
N $B4B2 The title is in place, so add the credits and wait for a while.
@ $B4B2 label=Animate_GameTitle_Credits
  $B4B2,$03 Call #R$B48C.
  $B4B5,$0F Pause for a while. Copying the ROM onto itself does nothing except
. use up time.
  $B4C4,$0B Clear the top third of the screen, by copying the first byte into
. the others.
N $B4CF Last, both words fly away.
  $B4CF,$02 Set a counter for #N$48 frames.
@ $B4D1 label=Animate_GameTitle_FlyAway_Loop
  $B4D1,$11 Move both words further away.
  $B4E2,$08 Spin the first word.
  $B4EA,$08 Spin the second word the other way.
  $B4F2,$01 Stash #REGbc on the stack.
  $B4F3,$03 Call #R$B346.
  $B4F6,$03 Print the credits again, as drawing the title removes them.
  $B4F9,$03 Restore the counter, and jump back to #R$B4D1 until the title has
. gone.
  $B4FC,$0D Clear the screen.
N $B509 Set up the demo, which shows each enemy along with how many points it's
. worth.
  $B509,$05 Mark this as the demo.
  $B50E,$05 Change #R$8C3C to a <code>RET</code>, so that nothing is displayed.
  $B513,$04 Change the colour at #R$960C to #COLOUR($00), so that the panel
. can't be seen.
  $B517,$03 Set up a game, and run the main loop once.
  $B51A,$05 Put #R$8C3C back to how it was.
  $B51F,$03 Clear the buffer.
  $B522,$05 Put the colour at #R$960C back to #COLOUR$43.
  $B527,$0D Clear the screen.
  $B534,$05 Clear the attributes of the panel.
  $B539,$07 Write #COLOUR$44 to the rest of the attribute buffer.
  $B540,$03 Show the picture.
  $B543,$12 Set where the tank starts, and the direction it's facing.
  $B555,$05 Drive the tank straight ahead.
  $B55A,$03 Jump to #R$B587.

c $B55D Display Demo Frame
@ $B55D label=Display_DemoFrame
D $B55D Runs the main loop once, and then adds the points and "PRESS S TO
. START".
N $B55D #UDGTABLE(default,centre)
. { #TEXTSCREEN#SIM(start=$B509,stop=$B59F,iy=$5C3A,sp=$FF00)
. #POKES$FE5F,$03 #FOR$01,$02||n|#SIM(start=$B59F,stop=$B59F)||
. #SCR$02(demo-frame)#POPS }
. UDGTABLE#
  $B55D,$03 Draw the enemy.
  $B560,$06 Change where the score is printed, to the bottom of the screen.
  $B566,$06 Print the number of points.
  $B56C,$08 Print "PRESS S TO START".
  $B574,$09 PRINT AT #N$15#RAW(,) #N$10.
  $B57D,$09 Print "POINTS". The first five letters are the <code>POINT</code>
. keyword. This also prints a space, so the cursor moves back to print the "S"
. over it.
  $B586,$01 Return.

c $B587 Run Demo
@ $B587 label=Run_Demo
D $B587 Shows the tank, the super tank, the saucer and the missile in turn,
. moving across the view. Each is worth the number of thousands of points held
. at *#R$FE76.
N $B587 #UDGTABLE(default,centre,centre)
. { #TEXTSCREEN#SIM(start=$B509,stop=$B59F,iy=$5C3A,sp=$FF00)
. #POKES$FE5F,$03 #FOR$01,$02||n|#SIM(start=$B59F,stop=$B59F)||
. #SCR$01(demo-tank)
. | #SIM(start=$B5AE,stop=$B5DA)
. #POKES$FE5F,$FE #FOR$01,$02||n|#SIM(start=$B5DA,stop=$B5DA)||
. #SCR$01(demo-super-tank) }
. { #SIM(start=$B5E9,stop=$B61D)
. #POKES$FE8F,$02 #FOR$01,$02||n|#SIM(start=$B61D,stop=$B61D)||
. #SCR$01(demo-saucer)
. | #POKES$FE6E,$00;$FE8F,$80 #SIM(start=$B62C,stop=$B649)
. #FOR$01,$0E||n|#SIM(start=$B649,stop=$B649)||
. #SCR$01(demo-missile)#POPS }
. UDGTABLE#
N $B587 The tank is worth #N$01 thousand points.
  $B587,$0C Keep the tank facing in the same direction.
  $B593,$03 Call #R$B55D.
  $B596,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B59A,$02,b$01 Keep only bit 1.
  $B59C,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B59F,$03 Fetch *#R$FE6E.
  $B5A2,$02,b$01 Keep only bit 7.
  $B5A4,$03 Jump back to #R$B587 while the tank can still be seen.
  $B5A7,$07 Jump back to #R$B587 if the tank hasn't reached the left of the
. view.
  $B5AE,$0C Start the super tank from the other side.
  $B5BA,$08 Drive the super tank straight ahead. The same value also marks it as
. a super tank.
N $B5C2 The super tank is worth #N$03 thousand points.
@ $B5C2 label=Run_Demo_SuperTank_Loop
  $B5C2,$0C Keep the super tank facing in the same direction.
  $B5CE,$03 Call #R$B55D.
  $B5D1,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B5D5,$02,b$01 Keep only bit 1.
  $B5D7,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B5DA,$03 Fetch *#R$FE6E.
  $B5DD,$02,b$01 Keep only bit 6.
  $B5DF,$03 Jump back to #R$B5C2 while the super tank can still be seen.
  $B5E2,$07 Jump back to #R$B5C2 if the super tank hasn't reached the right of
. the view.
  $B5E9,$0B Set the saucer moving to the left, without changing speed.
  $B5F4,$05 Add the saucer, and a tank which can't be seen.
  $B5F9,$0C Put the tank behind the player, and the saucer on the right.
N $B605 The saucer is worth #N$05 thousand points.
@ $B605 label=Run_Demo_Saucer_Loop
  $B605,$0C Set the points for the saucer.
  $B611,$03 Call #R$B55D.
  $B614,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B618,$02,b$01 Keep only bit 1.
  $B61A,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B61D,$03 Fetch *#R$FE6E.
  $B620,$02,b$01 Keep only bit 5.
  $B622,$03 Jump back to #R$B605 while the saucer can still be seen.
  $B625,$07 Jump back to #R$B605 if the saucer hasn't reached the left of the
. view.
  $B62C,$05 Let the missile zigzag #N$03 times.
  $B631,$06 Set the timer so that the main loop sends a missile straight away.
N $B637 The missile is worth #N$02 thousand points.
@ $B637 label=Run_Demo_Missile_Loop
  $B637,$06 Write #N($0002,$04,$04) to *#R$FE76.
  $B63D,$03 Call #R$B55D.
  $B640,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B644,$02,b$01 Keep only bit 1.
  $B646,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B649,$08 Jump back to #R$B637 until the missile is very close.
  $B651,$12 Clear the screen, and then set every attribute to #COLOUR$00.
  $B663,$06 Write #SKOOLKID$3D00(CHARSET)-#N$0100 to *#SKOOLKID$5C36(CHARS).
  $B669,$03 Jump to #R$B676.

c $B66C Print Characters
@ $B66C label=Print_Characters
D $B66C Prints a string using the ROM.
R $B66C HL Address of the text
R $B66C B Number of characters to print, or #N$00 for #N$0100 of them
  $B66C,$01 Fetch the next character.
  $B66D,$02 Stash the message pointer and the counter on the stack.
  $B66F,$01 Print the character.
  $B670,$02 Restore the counter and the message pointer from the stack.
  $B672,$03 Move on to the next character, and jump back to #R$B66C until
. they've all been printed.
  $B675,$01 Return.

c $B676 Print Instructions
@ $B676 label=Print_Instructions
D $B676 Prints two pages of instructions, with time to read each of them. These
. use the normal ZX Spectrum font.
  $B676,$08 Print the first #N$0100 characters of #R$C2C9.
  $B67E,$05 Print the other #N$26 characters.
N $B683 #UDGTABLE(default,centre)
. { #TEXTSCREEN$3C00 #SIM(start=$B676,stop=$B683,iy=$5C3A,sp=$FF00)
. #SCR$02(instructions-1)#POPS }
. UDGTABLE#
  $B683,$02 Set a counter for #N$64 pauses.
@ $B685 label=Print_Instructions_FirstPage_WaitForKey
  $B685,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B689,$02,b$01 Keep only bit 1.
  $B68B,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B68E,$01 Stash #REGbc on the stack.
  $B68F,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B69A,$03 Restore the counter, and jump back to #R$B685 until the time is up.
  $B69D,$0D Clear the screen.
  $B6AA,$08 Print the first #N$0100 characters of #R$C3EF.
  $B6B2,$05 Print the other #N$E2 characters.
N $B6B7 #UDGTABLE(default,centre)
. { #TEXTSCREEN$3C00 #SIM(start=$B69D,stop=$B6B7,iy=$5C3A,sp=$FF00)
. #SCR$02(instructions-2)#POPS }
. UDGTABLE#
  $B6B7,$02 Set a counter for #N$64 pauses.
@ $B6B9 label=Print_Instructions_SecondPage_WaitForKey
  $B6B9,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $B6BD,$02,b$01 Keep only bit 1.
  $B6BF,$03 Jump to #R$B0BC to start a game if S is being pressed.
  $B6C2,$01 Stash #REGbc on the stack.
  $B6C3,$0B Pause. Copying the ROM onto itself does nothing except use up time.
  $B6CE,$03 Restore the counter, and jump back to #R$B6B9 until the time is up.
  $B6D1,$06 Write #R$CABC-#N$0208 to *#SKOOLKID$5C36(CHARS).
N $B6D7 Go back to the title screen.
@ $B6D7 label=Print_Instructions_Exit
  $B6D7,$03 Jump to #R$B1F4.

u $B6DA Unused Instructions Code
@ $B6DA label=Unused_PrintInstructions
D $B6DA Nothing uses this. It does the same job as the end of #R$B587 and the
. whole of #R$B676, but the text it prints has moved since, and the first
. <code>CALL</code> goes to the middle of an instruction.
C $B6DA,$03 Store the result at *#R$FE76.
C $B6DD,$03 Call #R$B587(#N$B5FD).
C $B6E0,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
C $B6E4,$02,b$01 Keep only bit 1.
C $B6E6,$03 Jump to #R$B0BC if S is being pressed.
C $B6E9,$08 Jump to #R$B6D7 if the missile isn't close yet.
C $B6F1,$12 Clear the screen, and then set every attribute to #COLOUR$00.
C $B703,$06 Write #SKOOLKID$3D00(CHARSET)-#N$0100 to *#SKOOLKID$5C36(CHARS).
C $B709,$03 Jump to #R$B716.
N $B70C This is the same as #R$B66C.
@ $B70C label=Unused_PrintCharacters
C $B70C,$01 Fetch the next character.
C $B70D,$02 Stash the message pointer and the counter on the stack.
C $B70F,$01 Print the character.
C $B710,$02 Restore the counter and the message pointer from the stack.
C $B712,$03 Move on to the next character, and jump back to #R$B70C until
. they've all been printed.
C $B715,$01 Return.
N $B716 Print the first page.
@ $B716 label=Unused_PrintInstructions_FirstPage
C $B716,$08 Print #N$0100 characters, starting part way through #R$C2C9.
C $B71E,$05 Print another #N$10 characters.
C $B723,$02 Set a counter for #N$64 pauses.
@ $B725 label=Unused_PrintInstructions_FirstPage_WaitForKey
C $B725,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
C $B729,$02,b$01 Keep only bit 1.
C $B72B,$03 Jump to #R$B0BC if S is being pressed.
C $B72E,$01 Stash #REGbc on the stack.
C $B72F,$0B Pause. Copying the ROM onto itself does nothing except use up time.
C $B73A,$03 Restore the counter, and jump back to #R$B725 until the time is up.
C $B73D,$0D Clear the screen.
N $B74A Print the second page.
C $B74A,$08 Print #N$0100 characters, starting just before #R$C3EF.
C $B752,$05 Print another #N$EF characters.
C $B757,$02 Set a counter for #N$64 pauses.
@ $B759 label=Unused_PrintInstructions_SecondPage_WaitForKey
C $B759,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
C $B75D,$02,b$01 Keep only bit 1.
C $B75F,$03 Jump to #R$B0BC if S is being pressed.
C $B762,$01 Stash #REGbc on the stack.
C $B763,$0B Pause. Copying the ROM onto itself does nothing except use up time.
C $B76E,$03 Restore the counter, and jump back to #R$B759 until the time is up.
C $B771,$06 Write #R$CABC-#N$0208 to *#SKOOLKID$5C36(CHARS).
C $B777,$03 Jump to #R$B1F4.

c $B77A Enter Game
@ $B77A label=Enter_Game
D $B77A The game starts from here once #R$FF00@loader(Load_Game) has loaded it.
  $B77A,$03 Jump to #R$AD0C.

u $B77D
S $B77D,$0B39

t $C2B6 Messaging: Press S To Start
@ $C2B6 label=Messaging_PressStart
B $C2B6,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C2B9,$10 #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$10)))(press-start-1)

t $C2C9 Messaging: Controls
@ $C2C9 label=Messaging_Controls
D $C2C9 The first page of instructions.
B $C2C9,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C2CC,$09 "#STR(#PC,$04,$09)".
B $C2D5,$03 Newlines.
  $C2D8,$1D "#STR(#PC,$04,$1D)".
B $C2F5,$01 Newline.
  $C2F6,$1F "#STR(#PC,$04,$1F)".
B $C315,$01 Newline.
  $C316,$0D "#STR(#PC,$04,$0D)".
B $C323,$02 Newlines.
  $C325,$0B "#STR(#PC,$04,$0B)".
B $C330,$02 Newlines.
  $C332,$09 "#STR(#PC,$04,$04)#CHR$26#STR(#PC+$05,$04,$04)".
B $C33B,$01 Move to the next half of the screen.
  $C33C,$0B "#STR(#PC,$04,$0B)".
B $C347,$01 Newline.
  $C348,$06 "#STR(#PC,$04,$04)#CHR$26#STR(#PC+$05,$04,$01)".
B $C34E,$02 INVERSE: ON.
  $C350,$04 "#STR(#PC,$04,$04)".
B $C354,$02 INVERSE: OFF.
  $C356,$02 "#STR(#PC,$04,$02)".
B $C358,$01 Move to the next half of the screen.
  $C359,$0B "#STR(#PC,$04,$0B)".
B $C364,$03 Newlines.
  $C367,$0C "#STR(#PC,$04,$0C)".
B $C373,$02 Newlines.
  $C375,$09 "#STR(#PC,$04,$04)#CHR$26#STR(#PC+$05,$04,$04)".
B $C37E,$01 Move to the next half of the screen.
  $C37F,$0B "#STR(#PC,$04,$0B)".
B $C38A,$01 Newline.
  $C38B,$02 "#STR(#PC,$04,$02)".
B $C38D,$02 INVERSE: ON.
  $C38F,$05 "#STR(#PC,$04,$05)".
B $C394,$02 INVERSE: OFF.
  $C396,$05 "#STR(#PC,$04,$01)#CHR$26#STR(#PC+$02,$04,$03)".
B $C39B,$02 INVERSE: ON.
  $C39D,$03 "#STR(#PC,$04,$03)".
B $C3A0,$02 INVERSE: OFF.
B $C3A2,$01 Move to the next half of the screen.
  $C3A3,$0B "#STR(#PC,$04,$0B)".
B $C3AE,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C3B1,$09 "#STR(#PC,$04,$09)".
B $C3BA,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C3BD,$15 "#STR(#PC,$04,$15)".
B $C3D2,$01 Newline.
  $C3D3,$05 "#STR(#PC,$04,$05)".
B $C3D8,$02 INVERSE: ON.
  $C3DA,$04 "#STR(#PC,$04,$04)".
B $C3DE,$02 INVERSE: OFF.
  $C3E0,$0F "#STR(#PC,$04,$0F)".

t $C3EF Messaging: Advice
@ $C3EF label=Messaging_Advice
D $C3EF The second page of instructions. The bytes from #N$A5 upwards are
. keywords, which the ROM prints in full.
B $C3EF,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C3F2,$19 "#STR(#PC,$04,$19)".
B $C40B,$01 "TO" keyword.
  $C40C,$1E "#STR(#PC,$04,$1E)".
B $C42A,$01 "TO" keyword.
  $C42B,$40 "#STR(#PC,$04,$40)".
  $C46B,$1B "#STR(#PC,$04,$1B)".
B $C486,$01 "AND" keyword.
  $C487,$0E "#STR(#PC,$04,$0E)".
B $C495,$01 "MOVE" keyword.
  $C496,$08 "#STR(#PC,$04,$08)".
B $C49E,$01 "AND" keyword.
B $C49F,$01 "TO" keyword.
  $C4A0,$0A "#STR(#PC,$04,$0A)".
B $C4AA,$01 Newline.
  $C4AB,$02 "#STR(#PC,$04,$02)".
B $C4AD,$01 "MOVE" keyword.
  $C4AE,$13 "#STR(#PC,$04,$13)".
B $C4C1,$01 Newline.
  $C4C2,$13 "#STR(#PC,$04,$13)".
B $C4D5,$01 Newline.
  $C4D6,$1C "#STR(#PC,$04,$1C)".
B $C4F2,$01 "AND" keyword.
  $C4F3,$27 "#STR(#PC,$04,$27)".
B $C51A,$01 "AT" keyword.
  $C51B,$1B "#STR(#PC,$04,$1B)".
B $C536,$01 Newline.
  $C537,$2C "#STR(#PC,$04,$2C)".
B $C563,$02 Newlines.
  $C565,$12 "#STR(#PC,$04,$12)".
B $C577,$01 "AND" keyword.
  $C578,$14 "#STR(#PC,$04,$14)".
B $C58C,$01 "AND" keyword.
  $C58D,$23 "#STR(#PC,$04,$23)".
B $C5B0,$01 "NOT" keyword.
  $C5B1,$20 "#STR(#PC,$04,$20)".

t $C5D1 Messaging: Credits
@ $C5D1 label=Messaging_Credits
D $C5D1 The names shown underneath the game's title.
B $C5D1,$09
@ $C5DA label=Messaging_Credits_Text
B $C5DA,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C5DD,$0D #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0D)))(credits-1)
B $C5EA,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $C5ED,$0D #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0D)))(credits-2)
B $C5FA,$08 Unused.

b $C602 Model: Battle Lines
@ $C602 label=Model_Battle_Lines
D $C602 The lines which make up the word "BATTLE" in the game's title. As with
. every list for #R$805C, there's a count, and then four pointers for each line:
. two into the list of vertical screen positions, and two into the list of
. horizontal ones.
N $C602 #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE5E,$00,$05;$FE61,$03
. #SIM(start=$B346,stop=$B39C,sp=$FF00)#VIEW$09,$08(battle)#POPS }
. UDGTABLE#
  $C602,$01 Number of lines.
W $C603,$F0,$08

b $C6F3 Model: Zone Lines
@ $C6F3 label=Model_Zone_Lines
D $C6F3 The lines which make up the word "ZONE". This has to come straight after
. #R$C602.
N $C6F3 #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE02,$F3;$FE03,$C6;$FE8E,$00,$05;$FE91,$03
. #SIM(start=$B39C,stop=$B3EC,sp=$FF00)#VIEW$09,$08(zone)#POPS }
. UDGTABLE#
  $C6F3,$01 Number of lines.
W $C6F4,$B8,$08

u $C7AC
B $C7AC,$04

b $C7B0 Model: Battle Heights
@ $C7B0 label=Model_Battle_Heights
D $C7B0 The height of each point in "BATTLE". The top bit is the sign.
W $C7B0,$34,$08

b $C7E4 Model: Zone Heights
@ $C7E4 label=Model_Zone_Heights
D $C7E4 The height of each point in "ZONE". The top bit is the sign.
W $C7E4,$30,$08

b $C814 Model: Battle Sideways
@ $C814 label=Model_Battle_Sideways
D $C814 The sideways position of each point in "BATTLE".
W $C814,$34,$08

b $C848 Model: Zone Sideways
@ $C848 label=Model_Zone_Sideways
D $C848 The sideways position of each point in "ZONE".
W $C848,$2E,$08

u $C876
N $C876 The author's design notes list two sets of points here, for the words
. "GUNBOAT ATTACK". The heights started at #R$C7E4(#N$C812), so most of them
. have been replaced by the points for "ZONE".
W $C876,$1A,$08 What's left of the heights.
W $C890,$06
N $C896 All #N$3F of the sideways positions are still here.
W $C896,$7E,$08
W $C914,$06

b $C91A Model: Logo Lines
@ $C91A label=Model_Logo_Lines
D $C91A The lines which make up the "QS" logo.
N $C91A #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE5E,$00,$05;$FE60,$F4;$FE61,$07;$FE62,$F0
. #SIM(start=$B24D,stop=$B2B8,sp=$FF00)#VIEW$08,$0D(logo-qs)#POPS }
. UDGTABLE#
  $C91A,$01 Number of lines.
W $C91B,$D0,$08

u $C9EB
B $C9EB,$07

b $C9F2 Model: Logo Sideways
@ $C9F2 label=Model_Logo_Sideways
D $C9F2 The sideways position of each point in the "QS" logo.
W $C9F2,$34,$08

u $CA26
S $CA26,$02

b $CA28 Model: Logo Heights
@ $CA28 label=Model_Logo_Heights
D $CA28 The height of each point in the "QS" logo. The top bit is the sign.
W $CA28,$34,$08

u $CA5C
S $CA5C,$02

b $CA5E Model: Flat Depths
@ $CA5E label=Model_Flat_Depths
D $CA5E The logo and the title are completely flat, so all of these are zero.
W $CA5E,$34,$08

u $CA92
S $CA92,$02

b $CA94 Tune
@ $CA94 label=Tune
D $CA94 The theme from Tchaikovsky's "1812 Overture", which plays before a
. game. Each of the #N$0A notes is a word for the pitch, and then a word for
. the length.
W $CA94,$28,$08

b $CABC Font
@ $CABC label=Font
D $CABC There are only letters, a space and a copyright symbol, so
. #SKOOLKID$5C36(CHARS) is set to #N$0208 bytes before this. The space is stored
. as "[".
  $CABC,$08 #N((#PC-$CABC)/$08+$41): #UDG(#PC)
L $CABC,$08,$1C

t $CB9C Messaging: Congratulations
@ $CB9C label=Messaging_Congratulations
D $CB9C Printed one letter at a time when the player gets onto the high score
. table.
B $CB9C,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
B $CB9F,$02 INK: #INK(#PEEK(#PC+$01)).
B $CBA1,$02 BRIGHT: ON.
B $CBA3,$02 PAPER: #INK(#PEEK(#PC+$01)).
  $CBA5,$0F #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0F)))(congratulations-1)
B $CBB4,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CBB7,$1E #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$1E)))(congratulations-2)
B $CBD5,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CBD8,$0E #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0E)))(congratulations-3)
B $CBE6,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CBE9,$1A #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$1A)))(congratulations-4)
B $CC03,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CC06,$1B #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$1B)))(congratulations-5)
B $CC21,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CC24,$1E #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$1E)))(congratulations-6)
B $CC42,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CC45,$0A #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0A)))(congratulations-7)

u $CC4F
S $CC4F,$0D

b $CC5C Blood Positions
@ $CC5C label=Blood_Positions
D $CC5C How far down the screen each of the #N$20 drips of blood has run at the
. end of a game.
W $CC5C,$20,$08

b $CC7C Blood Speeds
@ $CC7C label=Blood_Speeds
D $CC7C How many rows each of the #N$20 drips of blood moves at a time.
W $CC7C,$20,$08

b $CC9C Model: Crack Lines
@ $CC9C label=Model_Crack_Lines
D $CC9C Three lists of lines, one after the other. Each adds more cracks to the
. view when the player has been hit.
N $CC9C The first cracks.
N $CC9C #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #POKES$FE02,$9C;$FE03,$CC
. #SIM(start=$ADEE,stop=$ADF1,sp=$FF00)#VIEW$05,$13(cracks-1)#POPS }
. UDGTABLE#
  $CC9C,$01 Number of lines.
W $CC9D,$28,$08
N $CCC5 The second cracks.
N $CCC5 #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #SIM(start=$AE0B,stop=$AE17,sp=$FF00)#VIEW$05,$13(cracks-2)#POPS }
. UDGTABLE#
  $CCC5,$01 Number of lines.
W $CCC6,$38,$08
N $CCFE The third cracks.
N $CCFE #UDGTABLE(default,centre)
. { #PUSHS #SIM(start=$8000,stop=$805B)
. #SIM(start=$AE2E,stop=$AE3D,sp=$FF00)#VIEW$05,$13(cracks-3)#POPS }
. UDGTABLE#
  $CCFE,$01 Number of lines.
W $CCFF,$30,$08
  $CD2F,$01 Unused.

b $CD30 Model: Crack Columns
@ $CD30 label=Model_Crack_Columns
D $CD30 The horizontal positions of the cracks. These are already screen
. positions, so they don't have to be turned or projected.
W $CD30,$28,$08

b $CD58 Model: Crack Rows
@ $CD58 label=Model_Crack_Rows
D $CD58 The vertical positions of the cracks.
W $CD58,$28,$08

b $CD80 Graphics: Digits
@ $CD80 label=Graphics_Digits
D $CD80 The digits for the score. The last three are the two halves of a tank,
. and a space.
  $CD80,$08 #N((#PC-$CD80)/$08): #UDG(#PC)
L $CD80,$08,$0D

t $CDE8 Messaging: Game Over
@ $CDE8 label=Messaging_GameOver
B $CDE8,$02 INK: #INK(#PEEK(#PC+$01)).
B $CDEA,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $CDEC,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CDEF,$0A #FONT#($C9B4,attr=$50,chars=0(#STR(#PC,$04,$0A)))(game-over-1)

u $CDF9
S $CDF9,$01

t $CDFA Messaging: Todays Greatest
@ $CDFA label=Messaging_TodaysGreatest
B $CDFA,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
  $CDFD,$0F #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$0F)))(todays-greatest-1)

u $CE0C
S $CE0C,$06

t $CE12 Messaging: Quicksilva Presents
@ $CE12 label=Messaging_QuicksilvaPresents
B $CE12,$03 PRINT AT (#PEEK(#PC+$01), #PEEK(#PC+$02)).
B $CE15,$02 INK: #INK(#PEEK(#PC+$01)).
B $CE17,$02 PAPER: #INK(#PEEK(#PC+$01)).
  $CE19,$13
. #FONT#($C9B4,attr=$44,chars=0(#STR(#PC,$04,$13)))(quicksilva-presents-1)

u $CE2C
S $CE2C,$14

b $CE40 Graphics: High Score
@ $CE40 label=Graphics_HighScore
W $CE40,$02 Screen address.
  $CE42,$01 Height in pixels.
  $CE43,$01 Width in columns.
  $CE44,$19,$05
. #UDGARRAY$05,$43,$04,$05($CE44-$CE48-$01){height=$14}(high-score)
  $CE5D,$01 Unused.

b $CE5E Graphics: Score
@ $CE5E label=Graphics_Score
W $CE5E,$02 Screen address.
  $CE60,$01 Height in pixels.
  $CE61,$01 Width in columns.
  $CE62,$48,$0C #UDGARRAY$0C,$43,$04,$0C($CE62-$CE6D-$01){height=$18}(score)

b $CEAA Graphics: Enemy In Range
@ $CEAA label=Graphics_EnemyInRange
W $CEAA,$02 Screen address.
  $CEAC,$01 Height in pixels.
  $CEAD,$01 Width in columns.
  $CEAE,$3C,$0A
. #UDGARRAY$0A,$43,$04,$0A($CEAE-$CEB7-$01){height=$18}(enemy-in-range)

b $CEEA Graphics: Enemy To Right
@ $CEEA label=Graphics_EnemyToRight
W $CEEA,$02 Screen address.
  $CEEC,$01 Height in pixels.
  $CEED,$01 Width in columns.
  $CEEE,$3C,$0A
. #UDGARRAY$0A,$43,$04,$0A($CEEE-$CEF7-$01){height=$18}(enemy-to-right)

b $CF2A Graphics: Enemy To Left
@ $CF2A label=Graphics_EnemyToLeft
W $CF2A,$02 Screen address.
  $CF2C,$01 Height in pixels.
  $CF2D,$01 Width in columns.
  $CF2E,$36,$09
. #UDGARRAY$09,$43,$04,$09($CF2E-$CF36-$01){height=$18}(enemy-to-left)

b $CF64 Graphics: Enemy To Rear
@ $CF64 label=Graphics_EnemyToRear
W $CF64,$02 Screen address.
  $CF66,$01 Height in pixels.
  $CF67,$01 Width in columns.
  $CF68,$36,$09
. #UDGARRAY$09,$43,$04,$09($CF68-$CF70-$01){height=$18}(enemy-to-rear)

b $CF9E Graphics: Motion Obstructed
@ $CF9E label=Graphics_MotionObstructed
W $CF9E,$02 Screen address.
  $CFA0,$01 Height in pixels.
  $CFA1,$01 Width in columns.
  $CFA2,$48,$0C
. #UDGARRAY$0C,$43,$04,$0C($CFA2-$CFAD-$01){height=$18}(motion-obstructed)

u $CFEA
S $CFEA,$16

b $D000 Model: Tank Lines (Right)
@ $D000 label=Model_Tank_Lines_Right
D $D000 The lines for a tank which is facing directly to the right.
N $D000 #UDGTABLE
. { #MODEL$D98A,$DA7E,$DB72,$10,$DEB0,$D000,$E8,$1200(tank-right) }
. UDGTABLE#
  $D000,$01 Number of lines.
W $D001,$50,$08
  $D051,$01 Unused.

b $D052 Model: Tank Lines (Front Right)
@ $D052 label=Model_Tank_Lines_FrontRight
D $D052 The lines for a tank which is facing partly towards the player, and
. partly to the right.
N $D052 #UDGTABLE
. { #MODEL$D98A,$DA7E,$DB72,$10,$DEB0,$D052,$20,$1200(tank-front-right) }
. UDGTABLE#
  $D052,$01 Number of lines.
W $D053,$88,$08
  $D0DB,$01 Unused.

b $D0DC Model: Tank Lines (Front)
@ $D0DC label=Model_Tank_Lines_Front
D $D0DC The lines for a tank which is facing the player.
N $D0DC #UDGTABLE
. { #MODEL$D98A,$DA7E,$DB72,$10,$DEB0,$D0DC,$40,$1200(tank-front) }
. UDGTABLE#
  $D0DC,$01 Number of lines.
W $D0DD,$58,$08
  $D135,$01 Unused.

b $D136 Model: Tank Lines (Front Left)
@ $D136 label=Model_Tank_Lines_FrontLeft
D $D136 The lines for a tank which is facing partly towards the player, and
. partly to the left.
N $D136 #UDGTABLE
. { #MODEL$D98A,$DA7E,$DB72,$10,$DEB0,$D136,$5C,$1200(tank-front-left) }
. UDGTABLE#
  $D136,$01 Number of lines.
W $D137,$88,$08
  $D1BF,$01 Unused.

b $D1C0 Model: Tank Lines (Left)
@ $D1C0 label=Model_Tank_Lines_Left
D $D1C0 The lines for a tank which is facing directly to the left.
N $D1C0 #UDGTABLE
. { #MODEL$D98A,$DA7E,$DB72,$10,$DEB0,$D1C0,$9C,$1200(tank-left) }
. UDGTABLE#
  $D1C0,$01 Number of lines.
W $D1C1,$50,$08
  $D211,$01 Unused.

b $D212 Model: Super Tank Lines (Right)
@ $D212 label=Model_SuperTank_Lines_Right
D $D212 The lines for a super tank which is facing to the right.
N $D212 #UDGTABLE
. { #MODEL$D9AA,$DA9E,$DB92,$0C,$DEA8,$D212,$10,$1900(super-tank-right) }
. UDGTABLE#
  $D212,$01 Number of lines.
W $D213,$60,$08
  $D273,$01 Unused.

b $D274 Model: Super Tank Lines (Front)
@ $D274 label=Model_SuperTank_Lines_Front
D $D274 The lines for a super tank which is facing the player.
N $D274 #UDGTABLE
. { #MODEL$D9AA,$DA9E,$DB92,$0C,$DEA8,$D274,$40,$1900(super-tank-front) }
. UDGTABLE#
  $D274,$01 Number of lines.
W $D275,$60,$08
  $D2D5,$01 Unused.

b $D2D6 Model: Super Tank Lines (Left)
@ $D2D6 label=Model_SuperTank_Lines_Left
D $D2D6 The lines for a super tank which is facing to the left.
N $D2D6 #UDGTABLE
. { #MODEL$D9AA,$DA9E,$DB92,$0C,$DEA8,$D2D6,$70,$1900(super-tank-left) }
. UDGTABLE#
  $D2D6,$01 Number of lines.
W $D2D7,$60,$08
  $D337,$01 Unused.

b $D338 Model: Saucer Lines
@ $D338 label=Model_Saucer_Lines
D $D338 The lines for the saucer. This looks the same from every side, so it
. only needs one list.
N $D338 #UDGTABLE(default,centre,centre,centre,centre)
. { #SAUCER$00(saucer-1)
. | #SAUCER$01(saucer-2)
. | #SAUCER$02(saucer-3)
. | #SAUCER$03(saucer-4) }
. UDGTABLE#
  $D338,$01 Number of lines.
W $D339,$58,$08
  $D391,$01 Unused.

b $D392 Model: Missile Lines (Right)
@ $D392 label=Model_Missile_Lines_Right
D $D392 The lines for a missile which is facing to the right.
N $D392 #UDGTABLE
. { #MODEL$D9C2,$DAB6,$DBAA,$07,$DE9E,$D392,$10,$1800(missile-right) }
. UDGTABLE#
  $D392,$01 Number of lines.
W $D393,$48,$08
  $D3DB,$01 Unused.

b $D3DC Model: Missile Lines (Front)
@ $D3DC label=Model_Missile_Lines_Front
D $D3DC The lines for a missile which is facing the player.
N $D3DC #UDGTABLE
. { #MODEL$D9C2,$DAB6,$DBAA,$07,$DE9E,$D3DC,$40,$1800(missile-front) }
. UDGTABLE#
  $D3DC,$01 Number of lines.
W $D3DD,$60,$08
  $D43D,$01 Unused.

b $D43E Model: Missile Lines (Left)
@ $D43E label=Model_Missile_Lines_Left
D $D43E The lines for a missile which is facing to the left.
N $D43E #UDGTABLE
. { #MODEL$D9C2,$DAB6,$DBAA,$07,$DE9E,$D43E,$70,$1800(missile-left) }
. UDGTABLE#
  $D43E,$01 Number of lines.
W $D43F,$48,$08
  $D487,$01 Unused.

b $D488 Model: Shell Lines
@ $D488 label=Model_Shell_Lines
D $D488 The lines for a shell, for both the player and the enemy.
N $D488 #UDGTABLE
. { #MODEL$D9D0,$DAC4,$DBB8,$04,$DE98,$D488,$20,$0600(shell) }
. UDGTABLE#
  $D488,$01 Number of lines.
W $D489,$18,$08
  $D4A1,$01 Unused.

b $D4A2 Model: Cube Lines
@ $D4A2 label=Model_Cube_Lines
D $D4A2 Three lists of lines, which are #N$3C bytes apart: one for each side on
. its own, and one for when both can be seen.
N $D4A2 The first side.
N $D4A2 #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D4A2,$40,$1000,$A526(cube-1) }
. UDGTABLE#
  $D4A2,$01 Number of lines.
W $D4A3,$20,$08
  $D4C3,$1B Unused.
N $D4DE The second side.
N $D4DE #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D4DE,$00,$1000,$A526(cube-2) }
. UDGTABLE#
  $D4DE,$01 Number of lines.
W $D4DF,$20,$08
  $D4FF,$1B Unused.
N $D51A Both sides.
N $D51A #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D51A,$20,$1000,$A526(cube-3) }
. UDGTABLE#
  $D51A,$01 Number of lines.
W $D51B,$38,$08
  $D553,$01 Unused.

b $D554 Model: Pyramid Lines
@ $D554 label=Model_Pyramid_Lines
D $D554 Three lists of lines, which are #N$3C bytes apart: one for each side on
. its own, and one for when both can be seen.
N $D554 The first side.
N $D554 #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D554,$40,$1000,$A503(pyramid-1) }
. UDGTABLE#
  $D554,$01 Number of lines.
W $D555,$18,$08
  $D56D,$23 Unused.
N $D590 The second side.
N $D590 #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D590,$00,$1000,$A503(pyramid-2) }
. UDGTABLE#
  $D590,$01 Number of lines.
W $D591,$18,$08
  $D5A9,$23 Unused.
N $D5CC Both sides.
N $D5CC #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D5CC,$20,$1000,$A503(pyramid-3) }
. UDGTABLE#
  $D5CC,$01 Number of lines.
W $D5CD,$28,$08
  $D5F5,$01 Unused.

b $D5F6 Model: Low Block Lines
@ $D5F6 label=Model_LowBlock_Lines
D $D5F6 Three lists of lines, which are #N$3C bytes apart: one for each side on
. its own, and one for when both can be seen.
N $D5F6 The first side.
N $D5F6 #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D5F6,$40,$1000(low-block-1) }
. UDGTABLE#
  $D5F6,$01 Number of lines.
W $D5F7,$38,$08
  $D62F,$03 Unused.
N $D632 The second side.
N $D632 #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D632,$00,$1000(low-block-2) }
. UDGTABLE#
  $D632,$01 Number of lines.
W $D633,$38,$08
  $D66B,$03 Unused.
N $D66E Both sides.
N $D66E #UDGTABLE
. { #MODEL$D9D8,$DACC,$DBC0,$07,$DE9E,$D66E,$20,$1000(low-block-3) }
. UDGTABLE#
  $D66E,$01 Number of lines.
W $D66F,$48,$08
  $D6B7,$01 Unused.

b $D6B8 Model: Tank Wreckage Lines
@ $D6B8 label=Model_TankWreckage_Lines
D $D6B8 The lines for the four pieces of a tank, or of a super tank, after it's
. been hit.
N $D6B8 #UDGTABLE
. { #EXPLODE$A9D2(tank-wreckage) }
. UDGTABLE#
  $D6B8,$01 Number of lines.
W $D6B9,$0110,$08
  $D7C9,$03 Unused.

b $D7CC Model: Saucer Wreckage Lines
@ $D7CC label=Model_SaucerWreckage_Lines
D $D7CC The lines for the four pieces of the saucer after it's been hit.
N $D7CC #UDGTABLE
. { #EXPLODE$A94D(saucer-wreckage) }
. UDGTABLE#
  $D7CC,$01 Number of lines.
W $D7CD,$E0,$08
  $D8AD,$03 Unused.

b $D8B0 Model: Missile Wreckage Lines
@ $D8B0 label=Model_MissileWreckage_Lines
D $D8B0 The lines for the four pieces of a missile after it's been hit.
N $D8B0 #UDGTABLE
. { #EXPLODE$AA24(missile-wreckage) }
. UDGTABLE#
  $D8B0,$01 Number of lines.
W $D8B1,$A8,$08
  $D959,$03 Unused.

b $D95C Model: Shell Burst Lines
@ $D95C label=Model_ShellBurst_Lines
D $D95C The lines for a shell which has just burst.
N $D95C #UDGTABLE
. { #MODEL$DA6A,$DB5E,$DC52,$0A,$DEA4,$D95C,$20,$0A00(shell-burst) }
. UDGTABLE#
  $D95C,$01 Number of lines.
W $D95D,$28,$08
  $D985,$05 Unused.

b $D98A Model: Tank Forwards
@ $D98A label=Model_Tank_Forwards
D $D98A The position of each point of the tank, measured along its length. The
. top bit is the sign.
W $D98A,$20,$08

b $D9AA Model: Super Tank Forwards
@ $D9AA label=Model_SuperTank_Forwards
D $D9AA The position of each point of the super tank, measured along its length.
. The top bit is the sign.
W $D9AA,$18,$08

b $D9C2 Model: Missile Forwards
@ $D9C2 label=Model_Missile_Forwards
D $D9C2 The position of each point of the missile, measured along its length.
. The top bit is the sign.
W $D9C2,$0E,$08

b $D9D0 Model: Shell Forwards
@ $D9D0 label=Model_Shell_Forwards
D $D9D0 The position of each point of a shell, measured along its length. The
. top bit is the sign.
W $D9D0,$08

b $D9D8 Model: Obstacle Forwards
@ $D9D8 label=Model_Obstacle_Forwards
D $D9D8 The position of each corner of an obstacle along one side. The top bit
. is the sign.
W $D9D8,$0E,$08

b $D9E6 Model: Tank Wreckage Forwards
@ $D9E6 label=Model_TankWreckage_Forwards
D $D9E6 The position of each point of the tank's wreckage in one direction. The
. top bit is the sign.
W $D9E6,$38,$08

b $DA1E Model: Saucer Wreckage Forwards
@ $DA1E label=Model_SaucerWreckage_Forwards
D $DA1E The position of each point of the saucer's wreckage in one direction.
. The top bit is the sign.
W $DA1E,$28,$08

b $DA46 Model: Missile Wreckage Forwards
@ $DA46 label=Model_MissileWreckage_Forwards
D $DA46 The position of each point of the missile's wreckage in one direction.
. The top bit is the sign.
W $DA46,$24,$08

b $DA6A Model: Shell Burst Forwards
@ $DA6A label=Model_ShellBurst_Forwards
D $DA6A The position of each point of a shell's burst in one direction. The top
. bit is the sign.
W $DA6A,$14,$08

b $DA7E Model: Tank Sideways
@ $DA7E label=Model_Tank_Sideways
D $DA7E The position of each point of the tank, measured across its width. The
. top bit is the sign.
W $DA7E,$20,$08

b $DA9E Model: Super Tank Sideways
@ $DA9E label=Model_SuperTank_Sideways
D $DA9E The position of each point of the super tank, measured across its width.
. The top bit is the sign.
W $DA9E,$18,$08

b $DAB6 Model: Missile Sideways
@ $DAB6 label=Model_Missile_Sideways
D $DAB6 The position of each point of the missile, measured across its width.
. The top bit is the sign.
W $DAB6,$0E,$08

b $DAC4 Model: Shell Sideways
@ $DAC4 label=Model_Shell_Sideways
D $DAC4 The position of each point of a shell, measured across its width. The
. top bit is the sign.
W $DAC4,$08

b $DACC Model: Obstacle Sideways
@ $DACC label=Model_Obstacle_Sideways
D $DACC The position of each corner of an obstacle along the other side. The top
. bit is the sign.
W $DACC,$0E,$08

b $DADA Model: Tank Wreckage Sideways
@ $DADA label=Model_TankWreckage_Sideways
D $DADA The position of each point of the tank's wreckage in the other
. direction. The top bit is the sign.
W $DADA,$38,$08

b $DB12 Model: Saucer Wreckage Sideways
@ $DB12 label=Model_SaucerWreckage_Sideways
D $DB12 The position of each point of the saucer's wreckage in the other
. direction. The top bit is the sign.
W $DB12,$28,$08

b $DB3A Model: Missile Wreckage Sideways
@ $DB3A label=Model_MissileWreckage_Sideways
D $DB3A The position of each point of the missile's wreckage in the other
. direction. The top bit is the sign.
W $DB3A,$24,$08

b $DB5E Model: Shell Burst Sideways
@ $DB5E label=Model_ShellBurst_Sideways
D $DB5E The position of each point of a shell's burst in the other direction.
. The top bit is the sign.
W $DB5E,$14,$08

b $DB72 Model: Tank Heights
@ $DB72 label=Model_Tank_Heights
D $DB72 The height of each point of the tank. Like all of the lists of heights,
. this is in the opposite order to the positions, as #R$88EA reverses them.
W $DB72,$20,$08

b $DB92 Model: Super Tank Heights
@ $DB92 label=Model_SuperTank_Heights
D $DB92 The height of each point of the super tank.
W $DB92,$18,$08

b $DBAA Model: Missile Heights
@ $DBAA label=Model_Missile_Heights
D $DBAA The height of each point of the missile, when it's on the ground.
W $DBAA,$0E,$08

b $DBB8 Model: Shell Heights
@ $DBB8 label=Model_Shell_Heights
D $DBB8 The height of each point of a shell.
W $DBB8,$08

b $DBC0 Model: Obstacle Heights
@ $DBC0 label=Model_Obstacle_Heights
D $DBC0 The height of each corner of the low block. The cubes and the pyramid
. are made from this too.
W $DBC0,$0E,$08

b $DBCE Model: Tank Wreckage Heights
@ $DBCE label=Model_TankWreckage_Heights
D $DBCE The height of each point of the tank's wreckage.
W $DBCE,$38,$08

b $DC06 Model: Saucer Wreckage Heights
@ $DC06 label=Model_SaucerWreckage_Heights
D $DC06 The height of each point of the saucer's wreckage.
W $DC06,$28,$08

b $DC2E Model: Missile Wreckage Heights
@ $DC2E label=Model_MissileWreckage_Heights
D $DC2E The height of each point of the missile's wreckage.
W $DC2E,$24,$08

b $DC52 Model: Shell Burst Heights
@ $DC52 label=Model_ShellBurst_Heights
D $DC52 The height of each point of a shell's burst.
W $DC52,$14,$08

b $DC66 Model: Saucer Sideways
@ $DC66 label=Model_Saucer_Sideways
D $DC66 The sideways position of each point of the saucer. There are four
. frames, so that it can spin without having to be turned.
N $DC66 In the first frame, the third and fourth corners are in the same place.
. They only differ in height, which squashes one side of the saucer flat.
W $DC66,$30,$08

b $DC96 Model: Saucer Forwards
@ $DC96 label=Model_Saucer_Forwards
D $DC96 The forwards position of each point of the saucer, for the same four
. frames.
W $DC96,$30,$08

b $DCC6 Model: Saucer Heights
@ $DCC6 label=Model_Saucer_Heights
D $DCC6 The height of each point of the saucer.
N $DCC6 The first four are the corners. The last of these is at
. #N($0028,$04,$04) instead of #N($0048,$04,$04), so one side of the saucer is
. slightly lower. The other two points are the top and the bottom.
W $DCC6,$0C,$08

g $DCD2 Sideways Positions
@ $DCD2 label=Workspace_Sideways
D $DCD2 Holds the sideways position of every point which is being drawn. Each
. kind of object has its own part of this, and some of the positions are kept
. for the next time around the main loop.
W $DCD2,$20,$08 The tank. The super tank only uses the first #N$18 bytes.
@ $DCF2 label=Workspace_Sideways_LogoAndTitle
W $DCF2,$18,$08 Only used by the logo and the title, which start at #R$DCD2.
@ $DD0A label=Workspace_Sideways_Missile
W $DD0A,$0E,$08 The missile.
@ $DD18 label=Workspace_Sideways_PlayerShell
W $DD18,$08 The player's shell.
@ $DD20 label=Workspace_Sideways_EnemyShell
W $DD20,$08 The enemy's shell.
@ $DD28 label=Workspace_Sideways_Obstacle
W $DD28,$0E,$08 The nearest obstacle.
@ $DD36 label=Workspace_Sideways_Wreckage
W $DD36,$38,$08 The wreckage.
@ $DD6E label=Workspace_Sideways_ShellBurst
W $DD6E,$14,$08 A shell which has just burst.

g $DD82 Distances
@ $DD82 label=Workspace_Distances
D $DD82 Holds the distance of every point which is being drawn, in the same
. layout as #R$DCD2.
W $DD82,$20,$08 The tank. The super tank only uses the first #N$18 bytes.
@ $DDA2 label=Workspace_Distances_LogoAndTitle
W $DDA2,$18,$08 Only used by the logo and the title, which start at #R$DD82.
@ $DDBA label=Workspace_Distances_Missile
W $DDBA,$0E,$08 The missile.
@ $DDC8 label=Workspace_Distances_PlayerShell
W $DDC8,$08 The player's shell.
@ $DDD0 label=Workspace_Distances_EnemyShell
W $DDD0,$08 The enemy's shell.
@ $DDD8 label=Workspace_Distances_Obstacle
W $DDD8,$0E,$08 The nearest obstacle.
@ $DDE6 label=Workspace_Distances_Wreckage
W $DDE6,$38,$08 The wreckage.
@ $DE1E label=Workspace_Distances_ShellBurst
W $DE1E,$14,$08 A shell which has just burst.

g $DE32 Moving Points
@ $DE32 label=Workspace_MovingPoints
D $DE32 Holds the positions and distances of the saucer, and the heights of the
. missile and of any wreckage. These all move without being turned.
W $DE32,$0C,$08 The sideways positions of the saucer.
@ $DE3E label=Workspace_MovingPoints_SaucerDistances
W $DE3E,$0C,$08 The distances of the saucer.
@ $DE4A label=Workspace_MovingPoints_MissileHeights
W $DE4A,$0E,$08 The heights of the missile.
@ $DE58 label=Workspace_MovingPoints_WreckageHeights
W $DE58,$38,$08 The heights of the wreckage.

g $DE90 Screen Columns
@ $DE90 label=Workspace_ScreenColumns
D $DE90 Holds the horizontal screen position of each point, for #R$805C to draw
. lines between.
W $DE90,$38,$08

g $DEC8 Screen Rows
@ $DEC8 label=Workspace_ScreenRows
D $DEC8 Holds the vertical screen position of each point, for #R$805C to draw
. lines between.
W $DEC8,$38,$08

s $DF00 View Buffer
@ $DF00 label=Buffer_View
D $DF00 The picture is drawn here before it's copied to the screen, so that the
. player never sees it being drawn. The layout is the same as the screen's,
. except that this also covers a few rows which aren't used.
  $DF00,$1800

g $F700 High Scores
@ $F700 label=HighScores
D $F700 The #N$08 best scores, in thousands of points. These are decimal.
W $F700,$10,$08

g $F710 High Scores Overflow
@ $F710 label=HighScores_Overflow
D $F710 Holds the score which drops off the bottom of the table.
W $F710,$02

g $F712 High Score Initials
@ $F712 label=HighScore_Initials
D $F712 The initials for each of the high scores. Each letter is five bits.
W $F712,$10,$08

g $F722 Initials Overflow
@ $F722 label=HighScore_Initials_Overflow
D $F722 Holds the initials which drop off the bottom of the table.
W $F722,$02

u $F724
S $F724,$0E

g $F732 Joystick Missing
@ $F732 label=Joystick_Missing
D $F732 Set to #N$F3 once #R$AD3E has found that there's no joystick.
B $F732,$01

u $F733
S $F733,$CD

g $F800 Row Addresses
@ $F800 label=Table_RowAddresses
D $F800 The buffer address for each of the #N$C0 rows. Created by #R$8000.
W $F800,$0180,$08

u $F980
S $F980,$80

g $FA00 Columns (Rightwards)
@ $FA00 label=Table_Columns_Right
D $FA00 The column and the pixel for each of the #N$0100 positions across the
. screen. Created by #R$8000.
B $FA00,$0200,$08

g $FC00 Columns (Leftwards)
@ $FC00 label=Table_Columns_Left
D $FC00 The same as #R$FA00, but with each pair of bytes swapped. Created by
. #R$8000.
B $FC00,$0200,$08

g $FE00 Stored Stack Pointer
@ $FE00 label=Stored_StackPointer
D $FE00 Keeps the stack pointer safe while it's being used to read or write
. data.
W $FE00,$02

g $FE02 Line List Pointer
@ $FE02 label=LineList_Pointer
D $FE02 Points to the next line for #R$805C to draw.
W $FE02,$02

g $FE04 Lines Remaining
@ $FE04 label=Lines_Remaining
D $FE04 The number of lines which are left to draw.
B $FE04,$01
B $FE05,$03

g $FE08 Line Start Column
@ $FE08 label=Line_StartColumn
D $FE08 The horizontal position of the top of the line which is being drawn.
W $FE08,$02

g $FE0A Line End Column
@ $FE0A label=Line_EndColumn
D $FE0A The horizontal position of the bottom of the line.
W $FE0A,$02

g $FE0C Line Width
@ $FE0C label=Line_Width
D $FE0C The width of the line.
W $FE0C,$02

g $FE0E Line Start Row
@ $FE0E label=Line_StartRow
D $FE0E The vertical position of the top of the line.
W $FE0E,$02

g $FE10 Line End Row
@ $FE10 label=Line_EndRow
D $FE10 The vertical position of the bottom of the line.
W $FE10,$02

g $FE12 Line Height
@ $FE12 label=Line_Height
D $FE12 The height of the line.
W $FE12,$02

g $FE14 Temporary Pointer
@ $FE14 label=Temporary_Pointer
D $FE14 Used at the end of a game, for the blood and the high scores.
W $FE14,$02

g $FE16 Current Initial
@ $FE16 label=Current_Initial
D $FE16 The letter being shown, and then which of the three initials it is.
W $FE16,$02

g $FE18 Entered Initials
@ $FE18 label=Entered_Initials
D $FE18 The initials which have been entered so far.
W $FE18,$02
B $FE1A,$02

g $FE1C Enemy Right Edge
@ $FE1C label=Enemy_RightEdge
D $FE1C The right edge of the enemy on the screen.
W $FE1C,$02

g $FE1E Enemy Left Edge
@ $FE1E label=Enemy_LeftEdge
D $FE1E The left edge of the enemy on the screen.
W $FE1E,$02

g $FE20 Obstacle Right Edge
@ $FE20 label=Obstacle_RightEdge
D $FE20 The right edge of the nearest obstacle on the screen.
W $FE20,$02

g $FE22 Obstacle Left Edge
@ $FE22 label=Obstacle_LeftEdge
D $FE22 The left edge of the nearest obstacle on the screen.
W $FE22,$02

g $FE24 Clear Side Sections
@ $FE24 label=ClearSections_Sides
D $FE24 The number of clear columns on the left of the view, and then on the
. right.
W $FE24,$02

g $FE26 Clear Middle Section
@ $FE26 label=ClearSections_Middle
D $FE26 The width of the clear section between two objects, and then the column
. it starts at.
W $FE26,$02

g $FE28 Second Object Section
@ $FE28 label=ObjectSections_Second
D $FE28 The width of the second section which is behind an object, and then the
. column it starts at.
W $FE28,$02

g $FE2A First Object Section
@ $FE2A label=ObjectSections_First
D $FE2A The width of the first section which is behind an object, and then the
. column it starts at.
W $FE2A,$02

g $FE2C Landscape Pointer
@ $FE2C label=Landscape_Pointer
D $FE2C Points to the column of #R$6900 which is at the left of the view.
W $FE2C,$02

g $FE2E Landscape Column Pointer
@ $FE2E label=Landscape_ColumnPointer
D $FE2E Points to the column which #R$8F53 is drawing.
W $FE2E,$02

g $FE30 Current Object Section
@ $FE30 label=ObjectSections_Current
D $FE30 The section which #R$8F53 is drawing.
W $FE30,$02

g $FE32 Sideways Positions Pointer
@ $FE32 label=SidewaysPositions_Pointer
D $FE32 Points to the sideways positions of the points of a model.
W $FE32,$02

g $FE34 Heights Pointer
@ $FE34 label=Heights_Pointer
D $FE34 Points to the heights of the points of a model.
W $FE34,$02

g $FE36 Distances Pointer
@ $FE36 label=Distances_Pointer
D $FE36 Points to the distances of the points of a model.
W $FE36,$02

g $FE38 Screen Columns Pointer
@ $FE38 label=ScreenColumns_Pointer
D $FE38 Points to where #R$8660 stores its horizontal screen positions.
W $FE38,$02

g $FE3A Screen Rows Pointer
@ $FE3A label=ScreenRows_Pointer
D $FE3A Points to where #R$8660 stores its vertical screen positions.
W $FE3A,$02

g $FE3C Model Right Edge
@ $FE3C label=Model_RightEdge
D $FE3C The right edge of the last model on the screen.
W $FE3C,$02

g $FE3E Model Left Edge
@ $FE3E label=Model_LeftEdge
D $FE3E The left edge of the last model on the screen.
W $FE3E,$02

g $FE40 Points To Project
@ $FE40 label=Points_ToProject
D $FE40 The number of points for #R$8660, not counting the first four.
B $FE40,$01
B $FE41,$01

g $FE42 Model Forwards Pointer
@ $FE42 label=Model_ForwardsPointer
D $FE42 Points to the first list of positions for a model.
W $FE42,$02
B $FE44,$02

g $FE46 Model Sideways Pointer
@ $FE46 label=Model_SidewaysPointer
D $FE46 Points to the second list of positions for a model.
W $FE46,$02

g $FE48 Sine Pointer
@ $FE48 label=Sine_Pointer
D $FE48 Points to the sine in #R$7C00 which #R$88EA is using.
W $FE48,$02

g $FE4A Object Sideways
@ $FE4A label=Object_Sideways
D $FE4A The sideways position of the object which is being turned.
W $FE4A,$02

g $FE4C Object Distance
@ $FE4C label=Object_Distance
D $FE4C The distance to the object which is being turned.
W $FE4C,$02

g $FE4E Counter
@ $FE4E label=Counter
D $FE4E Counts points, notes or movements.
B $FE4E,$01
B $FE4F,$01

g $FE50 Radar Blip Address
@ $FE50 label=Radar_BlipAddress
D $FE50 The screen address where the enemy was last plotted on the radar.
W $FE50,$02

g $FE52 Radar Sweep Pointer
@ $FE52 label=Radar_SweepPointer
D $FE52 Points to the current frame in #R$6300.
W $FE52,$02

g $FE54 Fire Pressed
@ $FE54 label=Fire_Pressed
D $FE54 Set when the player presses fire.
B $FE54,$01
B $FE55,$01

g $FE56 Player Movement
@ $FE56 label=Player_Movement
D $FE56 The player's movement, from #R$9132.
B $FE56,$01
B $FE57,$01

g $FE58 Enemy In Gunsight
@ $FE58 label=Enemy_InGunsight
D $FE58 Set when an enemy is in the gunsight.
B $FE58,$01
B $FE59,$01

g $FE5A Projection Stack Pointer
@ $FE5A label=Projection_StackPointer
D $FE5A Keeps the position in the list of screen positions when a model can't be
. seen.
W $FE5A,$02

g $FE5C Turn Routine
@ $FE5C label=Turn_Routine
D $FE5C The address of the routine for #R$91E6 to use.
W $FE5C,$02

g $FE5E Tank Sideways
@ $FE5E label=Tank_Sideways
D $FE5E The sideways position of the tank, or of the super tank.
W $FE5E,$02

g $FE60 Tank Distance
@ $FE60 label=Tank_Distance
D $FE60 The distance to the tank.
W $FE60,$02

g $FE62 Tank Direction
@ $FE62 label=Tank_Direction
D $FE62 The direction the tank is facing. A complete turn is #N$0200.
W $FE62,$02

g $FE64 Tank Bearing
@ $FE64 label=Tank_Bearing
D $FE64 The direction from the player to the tank.
W $FE64,$02

g $FE66 Tank Move
@ $FE66 label=Tank_Move
D $FE66 What the tank is doing. Bit 7 is set if it's coming for the player, bit
. 6 for driving straight ahead, bit 5 for reversing, and bits 3 and 4 for
. turning.
B $FE66,$01
B $FE67,$01

g $FE68 Tank Move Time
@ $FE68 label=Tank_MoveTime
D $FE68 How long is left before the tank picks another move.
B $FE68,$01
B $FE69,$01

g $FE6A Active Objects
@ $FE6A label=Active_Objects
D $FE6A Bit 7 is set if there's a tank, bit 6 for a super tank, bit 5 for a
. saucer, bit 4 for a missile, bit 3 for the player's shell, and bit 2 for the
. enemy's shell. Bits 0 and 1 are the kind of obstacle which is in view.
B $FE6A,$01
B $FE6B,$01

g $FE6C Active Explosions
@ $FE6C label=Active_Explosions
D $FE6C The objects which are exploding, using the same bits as #R$FE6A.
B $FE6C,$01
B $FE6D,$01

g $FE6E Visible Objects
@ $FE6E label=Visible_Objects
D $FE6E The objects which can be seen, using the same bits as #R$FE6A.
B $FE6E,$01
B $FE6F,$01

g $FE70 Enemy Timer
@ $FE70 label=Enemy_Timer
D $FE70 How many frames the current enemy has been around for.
W $FE70,$02

g $FE72 Enemy Count
@ $FE72 label=Enemy_Count
D $FE72 Counts the enemies, up to #N($19), and then starts again from zero. The
. higher this is, the quicker the enemies are to pick their next move.
B $FE72,$01
B $FE73,$01

g $FE74 Radar Sound
@ $FE74 label=Radar_Sound
D $FE74 The value to send to the speaker, which makes a sound when the radar's
. sweep passes over an enemy.
B $FE74,$01
B $FE75,$01

g $FE76 Score
@ $FE76 label=Score
D $FE76 The player's score in thousands of points. This is decimal.
W $FE76,$02

g $FE78 Missile Count
@ $FE78 label=Missile_Count
D $FE78 The number of missiles so far.
B $FE78,$01
B $FE79,$01

g $FE7A Missile Delay
@ $FE7A label=Missile_Delay
D $FE7A How long is left before the missile can change direction.
B $FE7A,$01
B $FE7B,$01

g $FE7C Missile Sideways
@ $FE7C label=Missile_Sideways
D $FE7C The sideways position of the missile.
W $FE7C,$02

g $FE7E Missile Height
@ $FE7E label=Missile_Height
D $FE7E The height of the missile.
W $FE7E,$02

g $FE80 Missile Distance
@ $FE80 label=Missile_Distance
D $FE80 The distance to the missile.
W $FE80,$02

g $FE82 Missile Zigzags
@ $FE82 label=Missile_Zigzags
D $FE82 One less than the number of times the missile can still zigzag.
B $FE82,$01
B $FE83,$01

g $FE84 Missile State
@ $FE84 label=Missile_State
D $FE84 What the missile is doing. Bit 7 is set when it's falling, and bit 2
. when it's climbing. Bits 3 to 6 are for the steps of a zigzag.
B $FE84,$01
B $FE85,$01

g $FE86 Missile Direction
@ $FE86 label=Missile_Direction
D $FE86 The direction the missile is facing.
W $FE86,$02

g $FE88 Missile Flicker
@ $FE88 label=Missile_Flicker
D $FE88 Swaps between two values, to make the missile flicker.
B $FE88,$01
B $FE89,$05

g $FE8E Saucer Sideways
@ $FE8E label=Saucer_Sideways
D $FE8E The sideways position of the saucer.
W $FE8E,$02

g $FE90 Saucer Distance
@ $FE90 label=Saucer_Distance
D $FE90 The distance to the saucer.
W $FE90,$02

g $FE92 Saucer Frame
@ $FE92 label=Saucer_Frame
D $FE92 The frame of the saucer's animation. This is also the angle of the
. second word in the game's title.
B $FE92,$01
B $FE93,$01

g $FE94 Saucer Timer
@ $FE94 label=Saucer_Timer
D $FE94 How long is left before the saucer changes its speed.
B $FE94,$01
B $FE95,$01

g $FE96 Saucer Speed
@ $FE96 label=Saucer_Speed
D $FE96 How far the saucer moves sideways each time.
W $FE96,$02

g $FE98 First Obstacle Sideways
@ $FE98 label=FirstObstacle_Sideways
D $FE98 The sideways position of the first obstacle, which is a cube.
W $FE98,$02

g $FE9A First Obstacle Distance
@ $FE9A label=FirstObstacle_Distance
D $FE9A The distance to the first obstacle.
W $FE9A,$02

g $FE9C Second Obstacle Sideways
@ $FE9C label=SecondObstacle_Sideways
D $FE9C The sideways position of the second obstacle, which is also a
. cube.
W $FE9C,$02

g $FE9E Second Obstacle Distance
@ $FE9E label=SecondObstacle_Distance
D $FE9E The distance to the second obstacle.
W $FE9E,$02

g $FEA0 Third Obstacle Sideways
@ $FEA0 label=ThirdObstacle_Sideways
D $FEA0 The sideways position of the third obstacle, which is a pyramid.
W $FEA0,$02

g $FEA2 Third Obstacle Distance
@ $FEA2 label=ThirdObstacle_Distance
D $FEA2 The distance to the third obstacle.
W $FEA2,$02

g $FEA4 Fourth Obstacle Sideways
@ $FEA4 label=FourthObstacle_Sideways
D $FEA4 The sideways position of the fourth obstacle, which is the low
. block.
W $FEA4,$02

g $FEA6 Fourth Obstacle Distance
@ $FEA6 label=FourthObstacle_Distance
D $FEA6 The distance to the fourth obstacle.
W $FEA6,$02

g $FEA8 Obstacle Direction
@ $FEA8 label=Obstacle_Direction
D $FEA8 The direction which all of the obstacles are facing.
W $FEA8,$02
B $FEAA,$02

g $FEAC Player Shell Sideways
@ $FEAC label=PlayerShell_Sideways
D $FEAC The sideways position of the player's shell.
W $FEAC,$02

g $FEAE Player Shell Distance
@ $FEAE label=PlayerShell_Distance
D $FEAE The distance to the player's shell.
W $FEAE,$02

g $FEB0 Player Shell Direction
@ $FEB0 label=PlayerShell_Direction
D $FEB0 The direction the player's shell is facing.
W $FEB0,$02

g $FEB2 Player Shell Time
@ $FEB2 label=PlayerShell_Time
D $FEB2 How long is left before the player's shell bursts.
B $FEB2,$01
B $FEB3,$01

g $FEB4 Enemy Shell Sideways
@ $FEB4 label=EnemyShell_Sideways
D $FEB4 The sideways position of the enemy's shell.
W $FEB4,$02

g $FEB6 Enemy Shell Distance
@ $FEB6 label=EnemyShell_Distance
D $FEB6 The distance to the enemy's shell.
W $FEB6,$02

g $FEB8 Enemy Shell Direction
@ $FEB8 label=EnemyShell_Direction
D $FEB8 The direction the enemy's shell is facing.
W $FEB8,$02

g $FEBA Enemy Shell Time
@ $FEBA label=EnemyShell_Time
D $FEBA How long is left before the enemy's shell bursts.
B $FEBA,$01
B $FEBB,$01

g $FEBC First Piece Sideways
@ $FEBC label=FirstPiece_Sideways
D $FEBC How far the first piece of wreckage has moved sideways.
W $FEBC,$02

g $FEBE First Piece Forwards
@ $FEBE label=FirstPiece_Forwards
D $FEBE How far the first piece of wreckage has moved forwards.
W $FEBE,$02

g $FEC0 Second Piece Sideways
@ $FEC0 label=SecondPiece_Sideways
D $FEC0 How far the second piece of wreckage has moved sideways.
W $FEC0,$02

g $FEC2 Second Piece Forwards
@ $FEC2 label=SecondPiece_Forwards
D $FEC2 How far the second piece of wreckage has moved forwards.
W $FEC2,$02

g $FEC4 Third Piece Sideways
@ $FEC4 label=ThirdPiece_Sideways
D $FEC4 How far the third piece of wreckage has moved sideways.
W $FEC4,$02

g $FEC6 Third Piece Forwards
@ $FEC6 label=ThirdPiece_Forwards
D $FEC6 How far the third piece of wreckage has moved forwards.
W $FEC6,$02

g $FEC8 Fourth Piece Sideways
@ $FEC8 label=FourthPiece_Sideways
D $FEC8 How far the fourth piece of wreckage has moved sideways.
W $FEC8,$02

g $FECA Fourth Piece Forwards
@ $FECA label=FourthPiece_Forwards
D $FECA How far the fourth piece of wreckage has moved forwards.
W $FECA,$02

g $FECC Wreckage Sideways
@ $FECC label=Wreckage_Sideways
D $FECC The sideways position of the centre of the wreckage.
W $FECC,$02

g $FECE Wreckage Height
@ $FECE label=Wreckage_Height
D $FECE The height of the wreckage.
W $FECE,$02

g $FED0 Wreckage Distance
@ $FED0 label=Wreckage_Distance
D $FED0 The distance to the centre of the wreckage.
W $FED0,$02

g $FED2 Wreckage Speed
@ $FED2 label=Wreckage_Speed
D $FED2 How fast the wreckage is moving up or down.
W $FED2,$02

g $FED4 Wreckage Direction
@ $FED4 label=Wreckage_Direction
D $FED4 The direction the wreckage is facing.
W $FED4,$02

g $FED6 Wreckage Time
@ $FED6 label=Wreckage_Time
D $FED6 How long is left before the wreckage disappears.
B $FED6,$01
B $FED7,$01

g $FED8 First Wreckage Sizes
@ $FED8 label=Wreckage_FirstSizes
D $FED8 The number of points in each of the first two pieces of wreckage.
W $FED8,$02

g $FEDA Last Wreckage Sizes
@ $FEDA label=Wreckage_LastSizes
D $FEDA The number of points in each of the last two pieces of wreckage.
W $FEDA,$02

g $FEDC Wreckage Lines Pointer
@ $FEDC label=Wreckage_LinesPointer
D $FEDC Points to the lines of the wreckage.
W $FEDC,$02

g $FEDE Wreckage Forwards Pointer
@ $FEDE label=Wreckage_ForwardsPointer
D $FEDE Points to the first list of positions for the wreckage.
W $FEDE,$02

g $FEE0 Wreckage Sideways Pointer
@ $FEE0 label=Wreckage_SidewaysPointer
D $FEE0 Points to the second list of positions for the wreckage.
W $FEE0,$02

g $FEE2 Wreckage Heights Pointer
@ $FEE2 label=Wreckage_HeightsPointer
D $FEE2 Points to the heights of the wreckage.
W $FEE2,$02

g $FEE4 Lives
@ $FEE4 label=Lives
D $FEE4 The number of tanks the player has left.
B $FEE4,$01
B $FEE5,$01

g $FEE6 Extra Tank Score
@ $FEE6 label=ExtraTank_Score
D $FEE6 The score which the player needs for the next extra tank.
W $FEE6,$02

g $FEE8 Nearest Obstacle Sideways
@ $FEE8 label=NearestObstacle_Sideways
D $FEE8 The sideways position of the nearest obstacle.
W $FEE8,$02

g $FEEA Nearest Obstacle Distance
@ $FEEA label=NearestObstacle_Distance
D $FEEA The distance to the nearest obstacle.
W $FEEA,$02

g $FEEC Demo Mode
@ $FEEC label=Demo_Mode
D $FEEC The top bit is set while the demo is running.
B $FEEC,$01
B $FEED,$01

g $FEEE Shell Burst Sideways
@ $FEEE label=ShellBurst_Sideways
D $FEEE The sideways position of a shell which has just burst.
W $FEEE,$02

g $FEF0 Shell Burst Distance
@ $FEF0 label=ShellBurst_Distance
D $FEF0 The distance to a shell which has just burst.
W $FEF0,$02

g $FEF2 Shell Burst Direction
@ $FEF2 label=ShellBurst_Direction
D $FEF2 The direction which the shell was facing.
W $FEF2,$02

u $FEF4
D $FEF4 The end of this is what's left of #R$FF00@loader(Load_Game).
S $FEF4,$0C
B $FF00,$27

c $FF27 Start Game (Alias)
@ $FF27 label=Start_Game_Alias
D $FF27 The last instruction of #R$FF00@loader(Load_Game), which starts the game
. once everything has loaded.
  $FF27,$03 Jump to #R$B77A.

u $FF2A
S $FF2A,$D6
