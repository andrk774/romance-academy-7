.localvar 0 arguments

:[0]
pushi.e -1
pushi.e 1
push.v [array]self.view_camera
pushbltn.v self.view_current
call.i view_set_camera(argc=2)
popz.v

:[end]