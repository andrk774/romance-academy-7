.localvar 0 arguments

:[0]
push.v self.salud
pushi.e 50
cmp.i.v GT
bf [2]

:[1]
push.i 16777215
pop.v.i self.life_color
b [5]

:[2]
push.v self.salud
pushi.e 25
cmp.i.v GT
bf [4]

:[3]
push.i 4235519
pop.v.i self.life_color
b [5]

:[4]
pushi.e 255
pop.v.i self.life_color

:[5]
pushi.e 860
push.v self.love_points
call.i string_width(argc=1)
pushi.e 2
conv.i.d
div.d.v
sub.v.i
pushi.e 26
conv.i.v
call.i sprite_get_width(argc=1)
pushi.e 3
mul.i.v
sub.v.v
pushi.e 8
add.i.v
pop.v.v self.h_x1
pushi.e 860
push.v self.love_points
call.i string_width(argc=1)
pushi.e 2
conv.i.d
div.d.v
add.v.i
pushi.e 26
conv.i.v
call.i sprite_get_width(argc=1)
pushi.e 3
mul.i.v
add.v.v
pushi.e 12
sub.i.v
pop.v.v self.h_x2
push.i 8388736
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 4
conv.i.v
call.i draw_set_font(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 129
conv.i.v
pushi.e 25
conv.i.v
push.v self.PT
pushi.e 57
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 129
conv.i.v
pushi.e 20
conv.i.v
push.v self.love_points
pushi.e 122
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 5
conv.i.v
call.i draw_set_font(argc=1)
popz.v
push.v self.CA
pushi.e 181
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.carisma
push.v self.pos_carisma_y
push.v self.pos_carisma
pushi.e 1
add.i.v
call.i draw_text(argc=3)
popz.v
push.v self.SA
pushi.e 246
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.salud
call.i string(argc=1)
push.s "%"@555
add.s.v
push.v self.pos_salud_y
push.v self.pos_salud
pushi.e 1
add.i.v
call.i draw_text(argc=3)
popz.v
push.v self.VI
pushi.e 310
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.vidas
pushi.e 327
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.DA
pushi.e 375
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.damage
call.i string(argc=1)
push.s "%"@555
add.s.v
push.v self.pos_damage_y
push.v self.pos_damage
pushi.e 1
add.i.v
call.i draw_text(argc=3)
popz.v
push.v self.PU
pushi.e 438
conv.i.v
pushi.e 860
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.power_ups
push.v self.pos_p_ups_y
push.v self.pos_p_ups
pushi.e 1
add.i.v
call.i draw_text(argc=3)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 4
conv.i.v
call.i draw_set_font(argc=1)
popz.v
push.v self.DI
push.s " "@462
add.s.v
pushglb.v global.day
call.i string(argc=1)
add.v.v
pushi.e 511
conv.i.v
pushi.e 802
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.HO
push.s " "@462
add.s.v
pushglb.v global.hour
call.i string(argc=1)
add.v.v
pushi.e 544
conv.i.v
pushi.e 802
conv.i.v
call.i draw_text(argc=3)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 4
conv.i.v
call.i draw_set_font(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 129
conv.i.v
pushi.e 25
conv.i.v
push.v self.PT
pushi.e 57
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 129
conv.i.v
pushi.e 20
conv.i.v
push.v self.love_points
pushi.e 122
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 5
conv.i.v
call.i draw_set_font(argc=1)
popz.v
push.v self.CA
pushi.e 181
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.carisma
push.v self.pos_carisma_y
push.v self.pos_carisma
pushi.e 1
sub.i.v
call.i draw_text(argc=3)
popz.v
push.v self.SA
pushi.e 246
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.life_color
call.i draw_set_color(argc=1)
popz.v
push.v self.salud
call.i string(argc=1)
push.s "%"@555
add.s.v
push.v self.pos_salud_y
push.v self.pos_salud
pushi.e 1
sub.i.v
call.i draw_text(argc=3)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
push.v self.VI
pushi.e 310
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.vidas
pushi.e 327
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.DA
pushi.e 375
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.damage
call.i string(argc=1)
push.s "%"@555
add.s.v
push.v self.pos_damage_y
push.v self.pos_damage
pushi.e 1
sub.i.v
call.i draw_text(argc=3)
popz.v
push.v self.PU
pushi.e 438
conv.i.v
pushi.e 858
conv.i.v
call.i draw_text(argc=3)
popz.v
pushglb.v global.power_ups
push.v self.pos_p_ups_y
push.v self.pos_p_ups
pushi.e 1
sub.i.v
call.i draw_text(argc=3)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 4
conv.i.v
call.i draw_set_font(argc=1)
popz.v
push.v self.DI
push.s " "@462
add.s.v
pushglb.v global.day
call.i string(argc=1)
add.v.v
pushi.e 511
conv.i.v
pushi.e 800
conv.i.v
call.i draw_text(argc=3)
popz.v
push.v self.HO
push.s " "@462
add.s.v
pushglb.v global.hour
call.i string(argc=1)
add.v.v
pushi.e 544
conv.i.v
pushi.e 800
conv.i.v
call.i draw_text(argc=3)
popz.v

:[end]