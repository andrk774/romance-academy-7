.localvar 0 arguments

:[0]
pushbltn.v self.argument0
pop.v.v self.Linea
pushbltn.v self.argument0
pushi.e 0
cmp.i.v EQ
bf [2]

:[1]
pushi.e 11
pop.v.i 16.sprite_index
pushi.e 1
pop.v.i 16.image_speed
pushi.e 21
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 20
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v

:[2]
pushbltn.v self.argument0
pushi.e 1
cmp.i.v EQ
bf [end]

:[3]
pushi.e 21
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 20
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 10
pop.v.i 16.sprite_index
pushi.e 2
pop.v.i 16.image_index
pushi.e 0
pop.v.i 16.image_speed

:[end]