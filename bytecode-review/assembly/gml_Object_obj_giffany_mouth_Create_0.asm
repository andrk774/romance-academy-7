.localvar 0 arguments

:[0]
push.s ""@138
pop.v.s global.letra
push.v 16.image_xscale
pop.v.v self.image_xscale
push.v 16.image_yscale
pop.v.v self.image_yscale
push.v 16.x
pushi.e 26
push.v self.image_xscale
mul.v.i
add.v.v
pop.v.v self.x
push.v 16.y
pushi.e 102
push.v self.image_yscale
mul.v.i
sub.v.v
pop.v.v self.y
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
push.s ""@138
pop.v.s self.old_letra
pushi.e 1
pop.v.i self.al

:[end]