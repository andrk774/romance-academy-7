.localvar 0 arguments

:[0]
push.v self.view_radius
pushi.e 10
sub.i.v
pop.v.v self.view_radius
push.v self.view_radius
call.i show_debug_message(argc=1)
popz.v

:[end]