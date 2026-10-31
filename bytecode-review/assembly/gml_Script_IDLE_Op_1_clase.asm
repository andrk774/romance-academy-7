.localvar 0 arguments

:[0]
pushbltn.v self.argument0
pushi.e 1
cmp.i.v EQ
bf [2]

:[1]
pushi.e 3
pop.v.i 16.image_index

:[2]
pushbltn.v self.argument0
pushi.e 2
cmp.i.v EQ
bf [4]

:[3]
pushi.e 21
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 20
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 16
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 33
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 41
pop.v.i 33.sprite_index

:[4]
pushbltn.v self.argument0
pushi.e 3
cmp.i.v EQ
bf [6]

:[5]
pushi.e 42
pop.v.i 33.sprite_index

:[6]
pushbltn.v self.argument0
pushi.e 4
cmp.i.v EQ
bf [8]

:[7]
pushi.e 21
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 20
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 16
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 33
conv.i.v
call.i instance_deactivate_object(argc=1)
popz.v
pushi.e 2
pop.v.i 16.image_index

:[8]
pushbltn.v self.argument0
pushi.e 5
cmp.i.v EQ
bf [end]

:[9]
pushi.e 1
pop.v.i 16.image_index

:[end]