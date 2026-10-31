.localvar 0 arguments

:[0]
pushglb.v global.damage
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
pushglb.v global.salud
pushi.e 100
cmp.i.v LT
b [3]

:[2]
push.e 0

:[3]
bf [5]

:[4]
push.v global.salud
pushi.e 5
add.i.v
pop.v.v global.salud

:[5]
pushi.e 1800
conv.i.v
pushi.e 1
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]