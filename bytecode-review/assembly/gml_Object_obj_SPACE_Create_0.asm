.localvar 0 arguments

:[0]
pushi.e 749
pop.v.i self.x
pushi.e 520
pop.v.i self.y
pushi.e 0
pop.v.i self.press
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
push.d 0.25
conv.d.v
pushi.e 0
conv.i.v
call.i path_start(argc=4)
popz.v
pushbltn.v self.os_type
pushi.e 4
cmp.i.v EQ
bf [end]

:[1]
pushi.e 17
pop.v.i self.sprite_index

:[end]