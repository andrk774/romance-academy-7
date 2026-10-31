.localvar 0 arguments

:[0]
pushglb.v global.love_points
pushi.e 0
cmp.i.v LT
bf [2]

:[1]
pushi.e 0
pop.v.i global.love_points

:[2]
pushglb.v global.love_points
pushbltn.v self.argument2
mul.v.v
pushi.e 100
conv.i.d
div.d.v
neg.v
pop.v.v self.points_percent
pushglb.v global.love_points
pop.v.v self.points
pushbltn.v self.argument0
pushi.e 0
cmp.i.v GT
bf [6]

:[3]
push.v global.love_points
pushbltn.v self.argument0
pushbltn.v self.argument0
pushglb.v global.carisma
pushi.e 10
mul.i.v
pushi.e 100
conv.i.d
div.d.v
mul.v.v
add.v.v
pushbltn.v self.argument0
pushglb.v global.damage
pushi.e 100
conv.i.d
div.d.v
mul.v.v
pushglb.v global.power_ups
pushi.e 1
add.i.v
mul.v.v
sub.v.v
call.i floor(argc=1)
add.v.v
pop.v.v global.love_points
pushglb.v global.damage
pushi.e 0
cmp.i.v GT
bf [5]

:[4]
push.v global.damage
pushbltn.v self.argument1
sub.v.v
pop.v.v global.damage

:[5]
b [22]

:[6]
push.v global.love_points
push.v self.points_percent
push.v self.points_percent
pushglb.v global.damage
pushi.e 100
conv.i.d
div.d.v
mul.v.v
add.v.v
call.i floor(argc=1)
add.v.v
pop.v.v global.love_points
pushglb.v global.love_points
push.v self.points
sub.v.v
push.v self.points
div.v.v
neg.v
pushi.e 100
mul.i.v
pop.v.v self.percent
pushglb.v global.salud
push.v self.percent
mul.v.v
pushi.e 100
conv.i.d
div.d.v
pop.v.v self.health_percent
push.v self.points
pushi.e 0
cmp.i.v LTE
bf [8]

:[7]
push.v global.salud
pushglb.v global.damage
pushi.e 25
mul.i.v
pushi.e 100
conv.i.d
div.d.v
sub.v.v
pop.v.v global.salud
b [10]

:[8]
push.v self.points
pushi.e 0
cmp.i.v GT
bf [10]

:[9]
push.v global.salud
push.v self.health_percent
push.v self.health_percent
pushglb.v global.damage
mul.v.v
pushi.e 100
conv.i.d
div.d.v
add.v.v
sub.v.v
pop.v.v global.salud

:[10]
push.v self.points
pushi.e 0
cmp.i.v LTE
bf [12]

:[11]
push.v self.points_percent
pushi.e 100
cmp.i.v EQ
b [13]

:[12]
push.e 0

:[13]
bf [15]

:[14]
push.v global.salud
pushglb.v global.damage
sub.v.v
pop.v.v global.salud

:[15]
pushglb.v global.damage
pushi.e 100
cmp.i.v LT
bf [17]

:[16]
push.v global.damage
pushbltn.v self.argument1
add.v.v
pop.v.v global.damage

:[17]
pushglb.v global.love_points
pushi.e 0
cmp.i.v LTE
bf [19]

:[18]
pushglb.v global.damage
pushi.e 0
cmp.i.v EQ
b [20]

:[19]
push.e 0

:[20]
bf [22]

:[21]
push.v global.salud
pushglb.v global.salud
pushbltn.v self.argument2
mul.v.v
pushi.e 100
conv.i.d
div.d.v
sub.v.v
pop.v.v global.salud

:[22]
push.v 32.love_points
pushi.e 0
cmp.i.v LT
bf [24]

:[23]
push.v global.salud
push.v 32.love_points
sub.v.v
pop.v.v global.salud
pushi.e 0
pop.v.i 32.love_points

:[24]
pushglb.v global.salud
pushi.e 0
cmp.i.v LTE
bf [end]

:[25]
pushi.e 0
pop.v.i global.salud

:[end]