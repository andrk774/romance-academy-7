.localvar 0 arguments

:[0]
pushbltn.v self.mouse_x
pop.v.v self.x
pushbltn.v self.mouse_y
pop.v.v self.y
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
pushbltn.v self.room
pushi.e 7
cmp.i.v NEQ
bf [end]

:[1]
push.d 0.5
pop.v.d self.image_xscale
push.d 0.5
pop.v.d self.image_yscale

:[end]