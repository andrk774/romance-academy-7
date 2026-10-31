.localvar 0 arguments

:[0]
pushbltn.v self.argument0
pop.v.v self.num_op
pushbltn.v self.argument1
pop.v.v self.op1
pushbltn.v self.argument2
pop.v.v self.op2
pushbltn.v self.argument3
pop.v.v self.op3
pushbltn.v self.argument4
pop.v.v self.scr
push.v 43.[instance]self.activo
pushi.e 0
cmp.i.v EQ
bf [3]

:[1]
push.v 42.[instance]self.activo
pushi.e 0
cmp.i.v EQ
bf [3]

:[2]
push.v 41.[instance]self.activo
pushi.e 0
cmp.i.v EQ
b [4]

:[3]
push.e 0

:[4]
bf [50]

:[5]
push.v self.num_op
pushi.e 1
cmp.i.v EQ
bf [7]

:[6]
push.v self.op1
pushi.e -1
pushi.e 1
pop.v.v [array]self.op

:[7]
push.v self.num_op
pushi.e 2
cmp.i.v EQ
bf [11]

:[8]
push.v self.op2
push.v self.op1
call.i choose(argc=2)
pushi.e -1
pushi.e 1
pop.v.v [array]self.op
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [10]

:[9]
push.v self.op2
pushi.e -1
pushi.e 2
pop.v.v [array]self.op
b [11]

:[10]
push.v self.op1
pushi.e -1
pushi.e 2
pop.v.v [array]self.op

:[11]
push.v self.num_op
pushi.e 3
cmp.i.v EQ
bf [50]

:[12]
push.v self.op3
push.v self.op2
push.v self.op1
call.i choose(argc=3)
pushi.e -1
pushi.e 1
pop.v.v [array]self.op
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [14]

:[13]
push.v self.op3
push.v self.op2
call.i choose(argc=2)
pushi.e -1
pushi.e 2
pop.v.v [array]self.op
b [17]

:[14]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op2
cmp.v.v EQ
bf [16]

:[15]
push.v self.op3
push.v self.op1
call.i choose(argc=2)
pushi.e -1
pushi.e 2
pop.v.v [array]self.op
b [17]

:[16]
push.v self.op2
push.v self.op1
call.i choose(argc=2)
pushi.e -1
pushi.e 2
pop.v.v [array]self.op

:[17]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [19]

:[18]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op2
cmp.v.v EQ
b [20]

:[19]
push.e 0

:[20]
bt [25]

:[21]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op2
cmp.v.v EQ
bf [23]

:[22]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
b [24]

:[23]
push.e 0

:[24]
b [26]

:[25]
push.e 1

:[26]
bf [28]

:[27]
push.v self.op3
pushi.e -1
pushi.e 3
pop.v.v [array]self.op
b [50]

:[28]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op3
cmp.v.v EQ
bf [30]

:[29]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op2
cmp.v.v EQ
b [31]

:[30]
push.e 0

:[31]
bt [36]

:[32]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op2
cmp.v.v EQ
bf [34]

:[33]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op3
cmp.v.v EQ
b [35]

:[34]
push.e 0

:[35]
b [37]

:[36]
push.e 1

:[37]
bf [39]

:[38]
push.v self.op1
pushi.e -1
pushi.e 3
pop.v.v [array]self.op
b [50]

:[39]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op3
cmp.v.v EQ
bf [41]

:[40]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
b [42]

:[41]
push.e 0

:[42]
bt [47]

:[43]
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [45]

:[44]
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op3
cmp.v.v EQ
b [46]

:[45]
push.e 0

:[46]
b [48]

:[47]
push.e 1

:[48]
bf [50]

:[49]
push.v self.op2
pushi.e -1
pushi.e 3
pop.v.v [array]self.op

:[50]
push.v self.num_op
pushi.e 0
cmp.i.v GT
bf [54]

:[51]
pushi.e -1
pushi.e 1
push.v [array]self.op
pop.v.v 41.[instance]self.opcion
pushi.e 1
pop.v.i 41.[instance]self.activo
push.s "1"@187
pop.v.s 41.[instance]self.numero
push.v self.scr
pop.v.v 41.[instance]self.scr
pushi.e -1
pushi.e 1
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [53]

:[52]
pushi.e 1
pop.v.i 41.[instance]self.correcto
b [54]

:[53]
pushi.e 0
pop.v.i 41.[instance]self.correcto

:[54]
push.v self.num_op
pushi.e 1
cmp.i.v GT
bf [58]

:[55]
pushi.e -1
pushi.e 2
push.v [array]self.op
pop.v.v 42.[instance]self.opcion
pushi.e 1
pop.v.i 42.[instance]self.activo
push.s "2"@190
pop.v.s 42.[instance]self.numero
push.v self.scr
pop.v.v 42.[instance]self.scr
pushi.e -1
pushi.e 2
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [57]

:[56]
pushi.e 1
pop.v.i 42.[instance]self.correcto
b [58]

:[57]
pushi.e 0
pop.v.i 42.[instance]self.correcto

:[58]
push.v self.num_op
pushi.e 2
cmp.i.v GT
bf [end]

:[59]
pushi.e -1
pushi.e 3
push.v [array]self.op
pop.v.v 43.[instance]self.opcion
pushi.e 1
pop.v.i 43.[instance]self.activo
push.s "3"@191
pop.v.s 43.[instance]self.numero
push.v self.scr
pop.v.v 43.[instance]self.scr
pushi.e -1
pushi.e 3
push.v [array]self.op
push.v self.op1
cmp.v.v EQ
bf [61]

:[60]
pushi.e 1
pop.v.i 43.[instance]self.correcto
b [end]

:[61]
pushi.e 0
pop.v.i 43.[instance]self.correcto

:[end]