.localvar 0 arguments

:[0]
pushi.e 0
conv.i.v
call.i event_user(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i event_user(argc=1)
popz.v
push.v self.love_points
pushglb.v global.love_points
cmp.v.v LT
bf [2]

:[1]
push.v self.love_points
pushi.e 1
add.i.v
pop.v.v self.love_points

:[2]
push.v self.love_points
pushglb.v global.love_points
cmp.v.v GT
bf [4]

:[3]
push.v self.love_points
pushi.e 1
sub.i.v
pop.v.v self.love_points

:[4]
push.v self.love_points
pushglb.v global.love_points
cmp.v.v NEQ
bf [6]

:[5]
pushi.e 1
pop.v.i 26.image_speed
b [11]

:[6]
pushi.e 0
pop.v.i 26.image_speed
push.v self.love_points
push.v self.carisma_up
cmp.v.v GTE
bf [8]

:[7]
push.v self.alarm_s
pushi.e 1
cmp.i.v EQ
b [9]

:[8]
push.e 0

:[9]
bf [11]

:[10]
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.alarm_s

:[11]
push.v self.damage
pushglb.v global.damage
cmp.v.v LT
bf [13]

:[12]
push.v self.damage
pushi.e 1
add.i.v
pop.v.v self.damage

:[13]
push.v self.damage
pushglb.v global.damage
cmp.v.v GT
bf [15]

:[14]
push.v self.damage
pushi.e 1
sub.i.v
pop.v.v self.damage

:[15]
push.v self.salud
pushglb.v global.salud
cmp.v.v LT
bf [17]

:[16]
push.v self.salud
pushi.e 1
add.i.v
pop.v.v self.salud

:[17]
push.v self.salud
pushglb.v global.salud
cmp.v.v GT
bf [19]

:[18]
push.v self.salud
pushi.e 1
sub.i.v
pop.v.v self.salud

:[19]
push.v self.p_ups
pushglb.v global.power_ups
cmp.v.v LT
bf [21]

:[20]
push.v self.p_ups
pushi.e 1
add.i.v
pop.v.v self.p_ups

:[21]
push.v self.p_ups
pushglb.v global.power_ups
cmp.v.v GT
bf [23]

:[22]
push.v self.p_ups
pushi.e 1
sub.i.v
pop.v.v self.p_ups

:[23]
push.v self.carisma
pushglb.v global.carisma
cmp.v.v LT
bf [25]

:[24]
push.v self.carisma
pushi.e 1
add.i.v
pop.v.v self.carisma

:[25]
push.v self.carisma
pushglb.v global.carisma
cmp.v.v GT
bf [27]

:[26]
push.v self.carisma
pushi.e 1
sub.i.v
pop.v.v self.carisma

:[27]
pushglb.v global.combo
pushi.e 1
cmp.i.v EQ
bf [29]

:[28]
push.i 100038
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
push.i 100039
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
b [30]

:[29]
push.i 100038
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
push.i 100039
conv.i.v
call.i instance_activate_object(argc=1)
popz.v

:[30]
push.v self.salud
pushi.e 0
cmp.i.v LTE
bf [end]

:[31]
pushi.e 28
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [end]

:[32]
pushi.e 28
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
pushi.e 316
conv.i.v
pushi.e 858
conv.i.v
call.i instance_create_depth(argc=4)
popz.v

:[end]