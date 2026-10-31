.localvar 0 arguments

:[0]
push.s ""@138
pop.v.s global.letra
pushi.e 226
pop.v.i self.x
pushi.e 495
pop.v.i self.y
push.d 2.5
pop.v.d self.image_xscale
push.d 2.5
pop.v.d self.image_yscale
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
pushi.e 20
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [2]

:[1]
pushi.e 20
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[2]
pushi.e 21
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [4]

:[3]
pushi.e 21
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
push.v self.y
push.v self.x
call.i instance_create_depth(argc=4)
popz.v

:[4]
pushi.e 1
pop.v.i self.al
pushglb.v global.quest
push.s "inicio"@68
cmp.s.v EQ
bf [6]

:[5]
pushi.e 0
pop.v.i self.image_index
b [end]

:[6]
pushi.e 1
pop.v.i self.image_index

:[end]