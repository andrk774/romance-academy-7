.localvar 0 arguments

:[0]
push.v self.sprite_index
pushi.e 37
cmp.i.v EQ
bf [2]

:[1]
push.v self.image_index
pushi.e 37
cmp.i.v EQ
b [3]

:[2]
push.e 0

:[3]
bf [5]

:[4]
pushi.e 38
pop.v.i self.image_index
pushi.e 0
pop.v.i self.image_speed

:[5]
push.v self.move
pushi.e 1
cmp.i.v EQ
bf [7]

:[6]
push.v self.x
pushi.e 5
sub.i.v
pop.v.v self.x

:[7]
pushi.e 37
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [9]

:[8]
push.v self.x
pushi.e 5
sub.i.v
pop.v.v self.x

:[9]
pushi.e 39
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [11]

:[10]
push.v self.x
pushi.e 5
add.i.v
pop.v.v self.x

:[11]
pushi.e 38
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [13]

:[12]
push.v self.y
pushi.e 5
sub.i.v
pop.v.v self.y

:[13]
pushi.e 40
conv.i.v
call.i keyboard_check(argc=1)
conv.v.b
bf [15]

:[14]
push.v self.y
pushi.e 5
add.i.v
pop.v.v self.y

:[15]
push.s "Position= "@560
push.v self.x
call.i string(argc=1)
add.v.s
push.s ", "@561
add.s.v
push.v self.y
call.i string(argc=1)
add.v.v
push.s "."@397
add.s.v
pop.v.v self.debug
push.v self.x
pushi.e -150
cmp.i.v LT
bf [end]

:[16]
pushi.e 0
pop.v.i 35.view_radius
pushi.e 38
conv.i.v
push.v self.layer
push.v self.y
push.v self.x
call.i instance_create_layer(argc=4)
popz.v
call.i instance_destroy(argc=0)
popz.v

:[end]