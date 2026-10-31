.localvar 0 arguments

:[0]
push.v self.Load
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.W
push.v self.WW
cmp.v.v LT
bf [3]

:[2]
push.v self.W
pushi.e 5
add.i.v
pop.v.v self.W

:[3]
push.v self.W
push.v self.WW
cmp.v.v GT
bf [5]

:[4]
push.v self.W
pushi.e 5
sub.i.v
pop.v.v self.W

:[5]
push.v self.H
push.v self.HH
cmp.v.v LT
bf [7]

:[6]
push.v self.H
pushi.e 5
add.i.v
pop.v.v self.H

:[7]
push.v self.H
push.v self.HH
cmp.v.v GT
bf [9]

:[8]
push.v self.H
pushi.e 5
sub.i.v
pop.v.v self.H

:[9]
push.v self.WW
pop.v.v self.bW
push.v self.HH
pop.v.v self.bH
push.v self.bW
push.v self.bH
div.v.v
pop.v.v self.aspect
push.v self.H
push.v self.bH
call.i min(argc=2)
pop.v.v self.h
push.v self.h
push.v self.aspect
mul.v.v
pop.v.v self.w
call.i window_center(argc=0)
popz.v
push.v self.H
push.v self.W
call.i display_set_gui_size(argc=2)
popz.v
push.v self.H
push.v self.W
call.i window_set_size(argc=2)
popz.v
call.i display_get_gui_height(argc=0)
call.i display_get_gui_width(argc=0)
pushbltn.v self.application_surface
call.i surface_resize(argc=3)
popz.v
push.v self.W
push.v self.WW
cmp.v.v EQ
bf [12]

:[10]
push.v self.H
push.v self.HH
cmp.v.v EQ
bf [12]

:[11]
push.v self.al
pushi.e 1
cmp.i.v EQ
b [13]

:[12]
push.e 0

:[13]
bf [end]

:[14]
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 2
pop.v.i self.al

:[end]