.localvar 0 arguments

:[0]
pushi.e 25
conv.i.v
pushi.e 10
conv.i.v
pushi.e 100
conv.i.v
call.i scr_points(argc=3)
popz.v
push.s "cosas_lindas"@92
conv.s.v
call.i scr_set_newquest(argc=1)
popz.v

:[end]