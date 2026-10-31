.localvar 0 arguments

:[0]
pushi.e 1
conv.i.v
pushi.e 15
conv.i.v
pushi.e 6
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 200
pop.v.i self.view_radius
pushi.e 0
pop.v.i self.wall_l_locked
pushi.e 0
pop.v.i self.wall_r_locked
pushi.e 0
pop.v.i self.wall_u_locked
pushi.e 0
pop.v.i self.wall_d_locked
pushi.e 0
pop.v.i self.wall_l
pushbltn.v self.room_width
pop.v.v self.wall_r
pushi.e 0
pop.v.i self.wall_u
pushbltn.v self.room_height
pop.v.v self.wall_d
pushi.e 1
pop.v.i self.view_enabled
pushi.e 1
pop.v.i self.view_visible

:[end]