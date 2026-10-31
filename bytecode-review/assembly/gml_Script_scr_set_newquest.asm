.localvar 0 arguments

:[0]
pushbltn.v self.argument0
pop.v.v global.quest
pushi.e 17
conv.i.v
call.i instance_destroy(argc=1)
popz.v
pushi.e 23
conv.i.v
call.i instance_destroy(argc=1)
popz.v
pushi.e 1
pop.v.i set_alarm

:[end]