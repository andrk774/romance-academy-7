.localvar 0 arguments

:[0]
pushglb.v global.letra
call.i string_upper(argc=1)
pop.v.v self.letra
push.v self.letra
push.s "?"@458
cmp.s.v NEQ
bt [6]

:[1]
push.v self.letra
push.s "!"@459
cmp.s.v NEQ
bt [6]

:[2]
push.v self.letra
push.s "¡"@460
cmp.s.v NEQ
bt [6]

:[3]
push.v self.letra
push.s "."@397
cmp.s.v NEQ
bt [6]

:[4]
push.v self.letra
push.s ","@461
cmp.s.v NEQ
bt [6]

:[5]
push.v self.letra
push.s " "@462
cmp.s.v NEQ
b [7]

:[6]
push.e 1

:[7]
bf [10]

:[8]
push.v self.letra
push.v self.old_letra
cmp.v.v NEQ
bf [10]

:[9]
pushi.e 3
conv.i.v
pushi.e 0
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.image_index
push.v self.letra
pop.v.v self.old_letra

:[10]
push.v self.letra
push.s "H"@353
cmp.s.v EQ
bt [13]

:[11]
push.v self.letra
push.s "M"@463
cmp.s.v EQ
bt [13]

:[12]
push.v self.letra
push.s "N"@464
cmp.s.v EQ
b [14]

:[13]
push.e 1

:[14]
bf [16]

:[15]
pushi.e 0
pop.v.i self.image_index

:[16]
push.v self.letra
push.s "B"@465
cmp.s.v EQ
bt [19]

:[17]
push.v self.letra
push.s "P"@466
cmp.s.v EQ
bt [19]

:[18]
push.v self.letra
push.s "V"@467
cmp.s.v EQ
b [20]

:[19]
push.e 1

:[20]
bf [22]

:[21]
pushi.e 2
pop.v.i self.image_index

:[22]
push.v self.letra
push.s "C"@468
cmp.s.v EQ
bt [27]

:[23]
push.v self.letra
push.s "S"@469
cmp.s.v EQ
bt [27]

:[24]
push.v self.letra
push.s "X"@470
cmp.s.v EQ
bt [27]

:[25]
push.v self.letra
push.s "Y"@425
cmp.s.v EQ
bt [27]

:[26]
push.v self.letra
push.s "Z"@471
cmp.s.v EQ
b [28]

:[27]
push.e 1

:[28]
bf [30]

:[29]
pushi.e 0
pop.v.i self.image_index

:[30]
push.v self.letra
push.s "A"@472
cmp.s.v EQ
bf [32]

:[31]
pushi.e 2
conv.i.v
pushi.e 1
conv.i.v
call.i choose(argc=2)
pop.v.v self.image_index

:[32]
push.v self.letra
push.s "E"@473
cmp.s.v EQ
bt [38]

:[33]
push.v self.letra
push.s "G"@474
cmp.s.v EQ
bt [38]

:[34]
push.v self.letra
push.s "J"@475
cmp.s.v EQ
bt [38]

:[35]
push.v self.letra
push.s "K"@476
cmp.s.v EQ
bt [38]

:[36]
push.v self.letra
push.s "Q"@477
cmp.s.v EQ
bt [38]

:[37]
push.v self.letra
push.s "T"@478
cmp.s.v EQ
b [39]

:[38]
push.e 1

:[39]
bf [41]

:[40]
pushi.e 2
pop.v.i self.image_index

:[41]
push.v self.letra
push.s "D"@479
cmp.s.v EQ
bt [47]

:[42]
push.v self.letra
push.s "I"@480
cmp.s.v EQ
bt [47]

:[43]
push.v self.letra
push.s "L"@481
cmp.s.v EQ
bt [47]

:[44]
push.v self.letra
push.s "Ñ"@482
cmp.s.v EQ
bt [47]

:[45]
push.v self.letra
push.s "R"@483
cmp.s.v EQ
bt [47]

:[46]
push.v self.letra
push.s "T"@478
cmp.s.v EQ
b [48]

:[47]
push.e 1

:[48]
bf [50]

:[49]
pushi.e 2
pop.v.i self.image_index

:[50]
push.v self.letra
push.s "O"@484
cmp.s.v EQ
bt [52]

:[51]
push.v self.letra
push.s "U"@485
cmp.s.v EQ
b [53]

:[52]
push.e 1

:[53]
bf [55]

:[54]
pushi.e 3
pop.v.i self.image_index

:[55]
push.v self.letra
push.s "F"@486
cmp.s.v EQ
bf [57]

:[56]
pushi.e 3
pop.v.i self.image_index

:[57]
push.v self.letra
push.s "."@397
cmp.s.v EQ
bt [60]

:[58]
push.v self.letra
push.s " "@462
cmp.s.v EQ
bt [60]

:[59]
push.v self.letra
push.s ","@461
cmp.s.v EQ
b [61]

:[60]
push.e 1

:[61]
bf [63]

:[62]
pushi.e 0
pop.v.i self.image_index

:[63]
push.v self.letra
push.s "?"@458
cmp.s.v EQ
bt [66]

:[64]
push.v self.letra
push.s "!"@459
cmp.s.v EQ
bt [66]

:[65]
push.v self.letra
push.s "¡"@460
cmp.s.v EQ
b [67]

:[66]
push.e 1

:[67]
bf [end]

:[68]
push.v self.al
pushi.e 1
cmp.i.v EQ
bf [end]

:[69]
pushi.e 5
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.al

:[end]