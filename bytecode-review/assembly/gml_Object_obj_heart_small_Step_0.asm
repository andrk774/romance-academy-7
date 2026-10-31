.localvar 0 arguments

:[0]
pushbltn.v self.room
pushi.e 2
cmp.i.v NEQ
bf [6]

:[1]
push.v self.tipo
push.s "Points"@505
cmp.s.v EQ
bf [5]

:[2]
push.v self.pos
pushi.e 1
cmp.i.v EQ
bf [4]

:[3]
push.v 32.h_x1
pushi.e 4
add.i.v
pop.v.v self.x
pushi.e 125
pop.v.i self.y
b [5]

:[4]
push.v 32.h_x2
pushi.e 4
sub.i.v
pop.v.v self.x
pushi.e 125
pop.v.i self.y

:[5]
b [7]

:[6]
push.d 0.1
pop.v.d self.gravity
push.v self.image_alpha
push.d 0.025
sub.d.v
pop.v.v self.image_alpha

:[7]
push.v self.image_alpha
pushi.e 0
cmp.i.v EQ
bf [end]

:[8]
call.i instance_destroy(argc=0)
popz.v

:[end]