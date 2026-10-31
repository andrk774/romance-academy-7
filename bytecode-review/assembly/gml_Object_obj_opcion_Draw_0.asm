.localvar 0 arguments

:[0]
call.i draw_self(argc=0)
popz.v
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [2]

:[1]
pushi.e 3
conv.i.v
call.i draw_set_font(argc=1)
popz.v
b [3]

:[2]
pushi.e 2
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
push.v self.numero
push.v self.Y1
push.v self.X1
pushi.e 2
add.i.v
call.i draw_text(argc=3)
popz.v
push.v self.numero
push.v self.Y1
push.v self.X1
pushi.e 3
add.i.v
call.i draw_text(argc=3)
popz.v
pushi.e 235
conv.i.v
pushi.e 20
conv.i.v
push.v self.opcion
call.i string_upper(argc=1)
push.v self.Y2
push.v self.X2
pushi.e 2
add.i.v
call.i draw_text_ext(argc=5)
popz.v
pushi.e 235
conv.i.v
pushi.e 20
conv.i.v
push.v self.opcion
call.i string_upper(argc=1)
push.v self.Y2
push.v self.X2
pushi.e 3
add.i.v
call.i draw_text_ext(argc=5)
popz.v
push.i 16777215
conv.i.v
call.i draw_set_color(argc=1)
popz.v
push.v self.numero
push.v self.Y1
push.v self.X1
call.i draw_text(argc=3)
popz.v
pushi.e 235
conv.i.v
pushi.e 20
conv.i.v
push.v self.opcion
call.i string_upper(argc=1)
push.v self.Y2
push.v self.X2
call.i draw_text_ext(argc=5)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_halign(argc=1)
popz.v

:[end]