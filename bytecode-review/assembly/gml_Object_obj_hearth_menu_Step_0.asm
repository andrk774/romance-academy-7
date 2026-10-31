.localvar 0 arguments

:[0]
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [3]

:[1]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
bf [3]

:[2]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
b [4]

:[3]
push.e 0

:[4]
bf [9]

:[5]
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 26
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
push.v self.angle
pushi.e 0
cmp.i.v NEQ
bf [7]

:[6]
push.v self.angle
pushi.e -1
mul.i.v
push.v self.angle
pushi.e 480
conv.i.v
pushi.e 360
conv.i.v
call.i irandom_range(argc=2)
pushi.e 2
mul.i.v
add.v.v
call.i choose(argc=2)
pop.v.v self.angle
b [8]

:[7]
pushi.e -9000
conv.i.v
pushi.e 9000
conv.i.v
call.i choose(argc=2)
pop.v.v self.angle

:[8]
pushi.e 15
conv.i.v
pushi.e 7
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.decrease

:[9]
push.v self.decrease
pushi.e 0
cmp.i.v GT
bf [11]

:[10]
push.v self.decrease
push.d 0.1
sub.d.v
pop.v.v self.decrease

:[11]
push.v self.image_angle
push.v self.angle
cmp.v.v GT
bf [13]

:[12]
push.v self.image_angle
push.v self.decrease
sub.v.v
pop.v.v self.image_angle

:[13]
push.v self.image_angle
push.v self.angle
cmp.v.v LT
bf [end]

:[14]
push.v self.image_angle
push.v self.decrease
add.v.v
pop.v.v self.image_angle

:[end]