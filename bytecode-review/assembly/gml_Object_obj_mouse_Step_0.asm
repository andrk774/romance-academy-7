.localvar 0 arguments

:[0]
pushbltn.v self.mouse_x
pop.v.v self.x
pushbltn.v self.mouse_y
pop.v.v self.y
pushbltn.v self.os_type
pushi.e 4
cmp.i.v EQ
bf [end]

:[1]
pushi.e 0
pop.v.i self.image_alpha

:[end]