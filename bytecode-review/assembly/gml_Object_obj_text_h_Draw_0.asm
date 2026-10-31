.localvar 0 arguments

:[0]
pushi.e 1
conv.i.v
call.i draw_set_font(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_valign(argc=1)
popz.v
pushi.e 1
conv.i.v
call.i draw_set_halign(argc=1)
popz.v
pushi.e 0
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 600
conv.i.v
pushi.e 40
conv.i.v
pushi.e -1
push.v self.num
conv.v.i
push.v [array]self.text
push.v self.y
push.v self.x
pushi.e 5
add.i.v
call.i draw_text_ext(argc=5)
popz.v
push.i 65535
conv.i.v
call.i draw_set_color(argc=1)
popz.v
pushi.e 600
conv.i.v
pushi.e 40
conv.i.v
pushi.e -1
push.v self.num
conv.v.i
push.v [array]self.text
push.v self.y
push.v self.x
call.i draw_text_ext(argc=5)
popz.v

:[end]