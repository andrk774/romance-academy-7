.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.image_index
pushi.e 90
conv.i.v
pushi.e 1
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]