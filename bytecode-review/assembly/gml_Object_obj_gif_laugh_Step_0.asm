.localvar 0 arguments

:[0]
pushglb.v global.laught
conv.v.b
not.b
bf [end]

:[1]
call.i instance_destroy(argc=0)
popz.v

:[end]