.localvar 0 arguments

:[0]
push.s ""@138
pop.v.s global.letra
pushi.e 255
pop.v.i self.x
pushi.e 496
pop.v.i self.y
push.d 2.5
pop.v.d self.image_xscale
push.d 2.5
pop.v.d self.image_yscale
pushi.e 0
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
push.s ""@138
pop.v.s self.old_letra
pushi.e 1
pop.v.i self.al
push.v self.id
call.i instance_deactivate_object(argc=1)
popz.v

:[end]