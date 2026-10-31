.localvar 0 arguments

:[0]
push.v self.image_index
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
pushi.e 1
pop.v.i self.image_speed

:[2]
push.v self.image_index
pushi.e 4
cmp.i.v EQ
bf [end]

:[3]
pushi.e -1
pop.v.i self.image_speed

:[end]