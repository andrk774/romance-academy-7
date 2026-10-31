.localvar 0 arguments

:[0]
call.i draw_self(argc=0)
popz.v
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v NEQ
bf [2]

:[1]
pushi.e 6
conv.i.v
call.i draw_set_font(argc=1)
popz.v
b [3]

:[2]
pushi.e 7
conv.i.v
call.i draw_set_font(argc=1)
popz.v

:[3]
pushi.e 1
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
push.i 8388736
conv.i.v
call.i draw_set_color(argc=1)
popz.v
push.v self.confirmacion
push.v self.y
pushi.e 135
add.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
pushi.e 3
add.i.v
call.i draw_text(argc=3)
popz.v
pushi.e 0
conv.i.v
push.d 1.5
conv.d.v
push.d 1.5
conv.d.v
push.v self.nombre
call.i string_upper(argc=1)
push.v self.y
pushi.e 25
sub.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
pushi.e 5
add.i.v
call.i draw_text_transformed(argc=6)
popz.v
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 3
conv.i.v
push.v self.Text
call.i string_upper(argc=1)
push.v self.digit
add.v.v
push.v self.y
pushi.e 18
push.v self.image_yscale
mul.v.i
add.v.v
pushi.e 2
add.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
pushi.e 5
add.i.v
call.i draw_text_transformed(argc=6)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
push.v self.confirmacion
push.v self.y
pushi.e 135
add.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
call.i draw_text(argc=3)
popz.v
pushi.e 0
conv.i.v
push.d 1.5
conv.d.v
push.d 1.5
conv.d.v
push.v self.nombre
call.i string_upper(argc=1)
push.v self.y
pushi.e 25
sub.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
call.i draw_text_transformed(argc=6)
popz.v
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 3
conv.i.v
push.v self.Text
call.i string_upper(argc=1)
push.v self.digit
add.v.v
push.v self.y
pushi.e 18
push.v self.image_yscale
mul.v.i
add.v.v
pushi.e 2
add.i.v
push.v self.x
pushi.e 92
push.v self.image_xscale
mul.v.i
add.v.v
call.i draw_text_transformed(argc=6)
popz.v

:[end]