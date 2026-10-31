.localvar 0 arguments

:[0]
pushbltn.v self.room
pushi.e 2
cmp.i.v EQ
bf [end]

:[1]
pushi.e 4
pop.v.i self.image_xscale
pushi.e 4
pop.v.i self.image_yscale
pushi.e 31
conv.i.v
push.v self.y
push.v self.x
call.i place_meeting(argc=3)
conv.v.b
bf [3]

:[2]
pushi.e 1
conv.i.v
call.i mouse_check_button_pressed(argc=1)
conv.v.b
b [4]

:[3]
push.e 0

:[4]
bf [end]

:[5]
pushi.e 3
pop.v.i self.image_index
pushi.e 90
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 26
conv.i.v
push.v self.depth
pushi.e 1
add.i.v
pushi.e 450
conv.i.v
pushi.e 510
conv.i.v
call.i instance_create_depth(argc=4)
pop.v.v self.hearth
pushi.e 4
conv.i.v
pushi.e 1
conv.i.v
call.i random_range(argc=2)
push.v self.hearth
conv.v.i
pop.v.v [stacktop]self.image_xscale
push.v self.hearth
conv.v.i
push.v [stacktop]self.image_xscale
push.v self.hearth
conv.v.i
pop.v.v [stacktop]self.image_yscale
pushi.e 135
conv.i.v
pushi.e 45
conv.i.v
call.i irandom_range(argc=2)
push.v self.hearth
conv.v.i
pop.v.v [stacktop]self.direction
push.d 5.5
conv.d.v
pushi.e 4
conv.i.v
call.i random_range(argc=2)
push.v self.hearth
conv.v.i
pop.v.v [stacktop]self.speed

:[end]