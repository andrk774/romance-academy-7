.localvar 0 arguments

:[0]
pushglb.v global.textbox
pushi.e 1
cmp.i.v EQ
bf [5]

:[1]
pushi.e 17
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [3]

:[2]
pushi.e 0
pop.v.i self.image_alpha
b [4]

:[3]
pushi.e 1
pop.v.i self.image_alpha

:[4]
b [end]

:[5]
pushi.e 0
pop.v.i self.image_alpha

:[end]