.localvar 0 arguments

:[0]
push.v self.out
pushi.e 1
cmp.i.v EQ
bf [2]

:[1]
pushi.e 0
pop.v.i self.image_alpha
b [3]

:[2]
pushi.e 1
pop.v.i self.image_alpha

:[3]
pushbltn.v self.room_width
pop.v.v self.image_xscale
pushbltn.v self.room_height
pop.v.v self.image_yscale
pushi.e 0
pop.v.i self.x
pushi.e 0
pop.v.i self.y
pushi.e 1
pop.v.i self.iniciar

:[end]