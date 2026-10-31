.localvar 0 arguments
.localvar 1 X 501
.localvar 2 Y 502

:[0]
pushi.e 8
conv.i.v
pushi.e 7
conv.i.v
call.i gpu_set_blendmode_ext(argc=2)
popz.v
push.v self.movement
pop.v.v local.X

:[1]
pushloc.v local.X
pushbltn.v self.room_width
cmp.v.v LT
bf [6]

:[2]
push.v self.movement
pop.v.v local.Y

:[3]
pushloc.v local.Y
pushbltn.v self.room_height
cmp.v.v LT
bf [5]

:[4]
pushi.e 1
conv.i.v
push.i 16777215
conv.i.v
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 3
conv.i.v
pushloc.v local.Y
pushloc.v local.X
pushi.e 0
conv.i.v
pushi.e 27
conv.i.v
call.i draw_sprite_ext(argc=9)
popz.v
push.v local.Y
pushi.e 138
add.i.v
pop.v.v local.Y
b [3]

:[5]
push.v local.X
pushi.e 138
add.i.v
pop.v.v local.X
b [1]

:[6]
pushi.e 0
conv.i.v
call.i gpu_set_blendmode(argc=1)
popz.v
pushi.e 1
conv.i.v
push.i 16777215
conv.i.v
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 3
conv.i.v
pushi.e 33
conv.i.v
pushi.e 93
conv.i.v
pushi.e 0
conv.i.v
pushi.e 28
conv.i.v
call.i draw_sprite_ext(argc=9)
popz.v

:[end]