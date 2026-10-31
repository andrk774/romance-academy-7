.localvar 0 arguments

:[0]
pushglb.v global.love_points
pop.v.v self.love_points
pushglb.v global.salud
pop.v.v self.salud
pushglb.v global.damage
pop.v.v self.damage
pushglb.v global.carisma
pop.v.v self.carisma
pushglb.v global.power_ups
pop.v.v self.p_ups
pushi.e 0
pop.v.i self.h_sub
pushi.e 0
pop.v.i self.h_x1
pushi.e 0
pop.v.i self.h_x2
pushi.e 1
pop.v.i self.alarm_s
pushi.e 500
pop.v.i self.carisma_up
pushi.e 0
pop.v.i self.pos_salud
pushi.e 0
pop.v.i self.pos_damage
pushi.e 0
pop.v.i self.pos_carisma
pushi.e 0
pop.v.i self.pos_p_ups
pushi.e 858
pop.v.i self.pos_x_old
pushi.e 0
pop.v.i self.pos_salud_y
pushi.e 0
pop.v.i self.pos_damage_y
pushi.e 0
pop.v.i self.pos_carisma_y
pushi.e 0
pop.v.i self.pos_p_ups_y
pushi.e 197
pop.v.i self.old_y_carisma
pushi.e 261
pop.v.i self.old_y_salud
pushi.e 391
pop.v.i self.old_y_damage
pushi.e 453
pop.v.i self.old_y_p_ups
pushi.e 150
conv.i.v
pushi.e 1
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "PUNTOS DE AMOR"@529
pop.v.s self.PT
push.s "CARISMA"@531
pop.v.s self.CA
push.s "SALUD"@533
pop.v.s self.SA
push.s "VIDA"@535
pop.v.s self.VI
push.s "DAÑO"@537
pop.v.s self.DA
push.s "POWER UPS"@539
pop.v.s self.PU
push.s "DÍA"@541
pop.v.s self.DI
push.s "HORA"@543
pop.v.s self.HO
b [end]

:[2]
push.s "LOVE POINTS"@545
pop.v.s self.PT
push.s "CHARISMA"@546
pop.v.s self.CA
push.s "HEALTH"@547
pop.v.s self.SA
push.s "LIFES"@548
pop.v.s self.VI
push.s "DAMAGE"@549
pop.v.s self.DA
push.s "POWER UPS"@539
pop.v.s self.PU
push.s "DAY"@550
pop.v.s self.DI
push.s "HOUR"@551
pop.v.s self.HO

:[end]