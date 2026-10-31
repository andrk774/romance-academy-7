.localvar 0 arguments

:[0]
pushi.e 38
conv.i.v
pushi.e 32
conv.i.v
pushi.e 79
conv.i.v
call.i make_color_rgb(argc=3)
pop.v.v self.color1
pushi.e 242
conv.i.v
pushi.e 231
conv.i.v
pushi.e 96
conv.i.v
call.i make_color_rgb(argc=3)
pop.v.v self.color2
push.v self.color1
call.i draw_set_color(argc=1)
popz.v
pushi.e 0
conv.i.v
push.v self.y
push.v self.sprite_height
add.v.v
pushi.e 3
sub.i.v
push.v self.x
push.v self.sprite_width
add.v.v
pushi.e 4
sub.i.v
push.v self.y
pushi.e 3
add.i.v
push.v self.x
pushi.e 4
add.i.v
call.i draw_rectangle(argc=5)
popz.v
push.v self.color2
call.i draw_set_color(argc=1)
popz.v
pushi.e 0
conv.i.v
push.v self.y
push.v self.sprite_height
add.v.v
pushi.e 3
sub.i.v
push.v self.x
push.v self.load_charge
add.v.v
pushi.e 4
sub.i.v
push.v self.y
pushi.e 3
add.i.v
push.v self.x
pushi.e 4
add.i.v
call.i draw_rectangle(argc=5)
popz.v
call.i draw_self(argc=0)
popz.v

:[end]