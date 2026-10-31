.localvar 0 arguments

:[0]
push.v self.salud
pushglb.v global.salud
cmp.v.v GT
bf [5]

:[1]
push.v self.pos_salud_y
push.v self.old_y_salud
pushi.e 5
sub.i.v
cmp.v.v GT
bf [3]

:[2]
push.v self.pos_salud_y
push.d 0.5
add.d.v
pop.v.v self.pos_salud_y
b [4]

:[3]
push.v self.old_y_salud
pushi.e 1
sub.i.v
pop.v.v self.pos_salud_y

:[4]
b [6]

:[5]
push.v self.old_y_salud
pop.v.v self.pos_salud_y

:[6]
push.v self.carisma
pushglb.v global.carisma
cmp.v.v GT
bf [11]

:[7]
push.v self.pos_carisma_y
push.v self.old_y_carisma
pushi.e 5
sub.i.v
cmp.v.v EQ
bf [9]

:[8]
push.v self.old_y_carisma
pushi.e 1
add.i.v
pop.v.v self.pos_carisma_y
b [10]

:[9]
push.v self.old_y_carisma
pushi.e 1
sub.i.v
pop.v.v self.pos_carisma_y

:[10]
b [12]

:[11]
push.v self.old_y_carisma
pop.v.v self.pos_carisma_y

:[12]
push.v self.damage
pushglb.v global.damage
cmp.v.v GT
bf [17]

:[13]
push.v self.pos_damage_y
push.v self.old_y_damage
pushi.e 5
sub.i.v
cmp.v.v EQ
bf [15]

:[14]
push.v self.old_y_damage
pushi.e 1
add.i.v
pop.v.v self.pos_damage_y
b [16]

:[15]
push.v self.old_y_damage
pushi.e 1
sub.i.v
pop.v.v self.pos_damage_y

:[16]
b [18]

:[17]
push.v self.old_y_damage
pop.v.v self.pos_damage_y

:[18]
push.v self.p_ups
pushglb.v global.damage
cmp.v.v GT
bf [23]

:[19]
push.v self.pos_p_ups_y
push.v self.old_y_p_ups
pushi.e 5
sub.i.v
cmp.v.v EQ
bf [21]

:[20]
push.v self.old_y_p_ups
push.d 0.5
add.d.v
pop.v.v self.pos_p_ups_y
b [22]

:[21]
push.v self.old_y_p_ups
push.d 0.5
sub.d.v
pop.v.v self.pos_p_ups_y

:[22]
b [end]

:[23]
push.v self.old_y_p_ups
pop.v.v self.pos_p_ups_y

:[end]