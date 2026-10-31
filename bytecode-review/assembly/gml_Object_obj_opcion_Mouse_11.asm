.localvar 0 arguments

:[0]
push.v self.interactive
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
pushi.e 0
pop.v.i self.image_index

:[end]