.localvar 0 arguments

:[0]
push.v self.path
pushi.e 0
cmp.i.v GT
bf [2]

:[1]
push.v self.path
push.d 0.1
sub.d.v
pop.v.v self.path
b [end]

:[2]
call.i path_end(argc=0)
popz.v

:[end]