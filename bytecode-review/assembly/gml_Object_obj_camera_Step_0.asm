.localvar 0 arguments

:[0]
push.v self.view_radius
pushi.e 200
cmp.i.v NEQ
bf [2]

:[1]
push.v 37.mini
pushi.e 1
cmp.i.v NEQ
b [3]

:[2]
push.e 0

:[3]
bf [5]

:[4]
push.v self.view_radius
pushi.e 10
add.i.v
pop.v.v self.view_radius

:[5]
pushi.e 34
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [7]

:[6]
pushi.e 34
pop.v.i self.obj
b [12]

:[7]
pushi.e 39
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [9]

:[8]
pushi.e 39
pop.v.i self.obj
b [12]

:[9]
pushi.e 38
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [11]

:[10]
pushi.e 38
pop.v.i self.obj
b [12]

:[11]
pushi.e 37
pop.v.i self.obj

:[12]
pushi.e 65
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [14]

:[13]
push.v self.wall_l_locked
conv.v.b
not.b
pop.v.b self.wall_l_locked

:[14]
pushi.e 68
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [16]

:[15]
push.v self.wall_r_locked
conv.v.b
not.b
pop.v.b self.wall_r_locked

:[16]
pushi.e 87
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [18]

:[17]
push.v self.wall_u_locked
conv.v.b
not.b
pop.v.b self.wall_u_locked

:[18]
pushi.e 83
conv.i.v
call.i keyboard_check_pressed(argc=1)
conv.v.b
bf [20]

:[19]
push.v self.wall_d_locked
conv.v.b
not.b
pop.v.b self.wall_d_locked

:[20]
push.v self.wall_l_locked
pushi.e 0
cmp.i.v EQ
bf [22]

:[21]
push.v self.obj
conv.v.i
push.v [stacktop]self.x
push.v self.view_radius
sub.v.v
pop.v.v self.wall_l

:[22]
push.v self.wall_r_locked
pushi.e 0
cmp.i.v EQ
bf [24]

:[23]
push.v self.obj
conv.v.i
push.v [stacktop]self.x
push.v self.view_radius
add.v.v
pop.v.v self.wall_r

:[24]
push.v self.wall_u_locked
pushi.e 0
cmp.i.v EQ
bf [26]

:[25]
push.v self.obj
conv.v.i
push.v [stacktop]self.y
push.v self.view_radius
sub.v.v
pop.v.v self.wall_u

:[26]
push.v self.wall_d_locked
pushi.e 0
cmp.i.v EQ
bf [28]

:[27]
push.v self.obj
conv.v.i
push.v [stacktop]self.y
push.v self.view_radius
add.v.v
pop.v.v self.wall_d

:[28]
push.v self.wall_l
pushi.e -1
push.l 0
conv.l.i
pop.v.v [array]self.view_xview
push.v self.wall_u
pushi.e -1
push.l 0
conv.l.i
pop.v.v [array]self.view_yview
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_yview
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_xview
call.i window_set_position(argc=2)
popz.v
push.v self.wall_r
push.v self.wall_l
sub.v.v
pushi.e -1
push.l 0
conv.l.i
pop.v.v [array]self.view_wview
push.v self.wall_d
push.v self.wall_u
sub.v.v
pushi.e -1
push.l 0
conv.l.i
pop.v.v [array]self.view_hview
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_hview
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_wview
call.i window_set_size(argc=2)
popz.v
push.v self.view_radius
pushi.e 0
cmp.i.v GT
bf [end]

:[29]
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_hview
pushi.e -1
push.l 0
conv.l.i
push.v [array]self.view_wview
pushbltn.v self.application_surface
call.i surface_resize(argc=3)
popz.v

:[end]