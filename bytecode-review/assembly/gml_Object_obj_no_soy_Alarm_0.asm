.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i 35.view_radius
pushi.e 39
conv.i.v
push.v self.layer
push.v self.y
push.v self.x
call.i instance_create_layer(argc=4)
popz.v
call.i instance_destroy(argc=0)
popz.v

:[end]