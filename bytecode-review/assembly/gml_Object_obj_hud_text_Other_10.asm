.localvar 0 arguments

:[0]
push.v self.salud
pushglb.v global.salud
cmp.v.v LT
bf [5]

:[1]
push.v self.pos_salud
push.v self.pos_x_old
pushi.e 7
sub.i.v
cmp.v.v EQ
bf [3]

:[2]
push.v self.pos_salud
push.d 0.5
add.d.v
pop.v.v self.pos_salud
b [4]

:[3]
push.v self.pos_x_old
push.d 0.5
sub.d.v
pop.v.v self.pos_salud

:[4]
b [6]

:[5]
push.v self.pos_x_old
pop.v.v self.pos_salud

:[6]
push.v self.damage
pushglb.v global.damage
cmp.v.v LT
bf [11]

:[7]
push.v self.pos_damage
push.v self.pos_x_old
pushi.e 7
sub.i.v
cmp.v.v EQ
bf [9]

:[8]
push.v self.pos_damage
push.d 0.5
add.d.v
pop.v.v self.pos_damage
b [10]

:[9]
push.v self.pos_x_old
push.d 0.5
sub.d.v
pop.v.v self.pos_damage

:[10]
b [12]

:[11]
push.v self.pos_x_old
pop.v.v self.pos_damage

:[12]
push.v self.carisma
pushglb.v global.carisma
cmp.v.v LT
bf [17]

:[13]
push.v self.pos_carisma
push.v self.pos_x_old
pushi.e 7
sub.i.v
cmp.v.v EQ
bf [15]

:[14]
push.v self.pos_carisma
push.d 0.5
add.d.v
pop.v.v self.pos_carisma
b [16]

:[15]
push.v self.pos_x_old
push.d 0.5
sub.d.v
pop.v.v self.pos_carisma

:[16]
b [18]

:[17]
push.v self.pos_x_old
pop.v.v self.pos_carisma

:[18]
push.v self.pos_p_ups
pushglb.v global.power_ups
cmp.v.v LT
bf [23]

:[19]
push.v self.pos_p_ups
push.v self.pos_x_old
pushi.e 7
sub.i.v
cmp.v.v EQ
bf [21]

:[20]
push.v self.pos_p_ups
push.d 0.5
add.d.v
pop.v.v self.pos_p_ups
b [22]

:[21]
push.v self.pos_x_old
push.d 0.5
sub.d.v
pop.v.v self.pos_p_ups

:[22]
b [end]

:[23]
push.v self.pos_x_old
pop.v.v self.pos_p_ups

:[end]