.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i self.out
pushi.e 0
pop.v.i self.iniciar
pushi.e 1
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]