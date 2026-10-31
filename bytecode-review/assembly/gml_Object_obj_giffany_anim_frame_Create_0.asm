.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.move
pushi.e 2
conv.i.v
push.s "Background"@558
conv.s.v
call.i layer_hspeed(argc=2)
popz.v

:[end]