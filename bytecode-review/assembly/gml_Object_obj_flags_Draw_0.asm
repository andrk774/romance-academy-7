.localvar 0 arguments

:[0]
push.d 0.75
conv.d.v
pushi.e 0
conv.i.v
push.v self.image_angle
push.v self.image_yscale
push.d 0.05
add.d.v
push.v self.image_xscale
push.d 0.03
add.d.v
push.v self.y
pushi.e 5
add.i.v
push.v self.x
pushi.e 7
add.i.v
push.v self.image_index
push.v self.sprite_index
call.i draw_sprite_ext(argc=9)
popz.v
call.i draw_self(argc=0)
popz.v

:[end]