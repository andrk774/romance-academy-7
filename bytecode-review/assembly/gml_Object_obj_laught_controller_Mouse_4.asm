.localvar 0 arguments

:[0]
push.v 16.image_index
pushi.e 0
cmp.i.v NEQ
bf [end]

:[1]
push.v self.click_count
pushi.e 2
cmp.i.v NEQ
bf [3]

:[2]
push.v self.click_count
pushi.e 1
add.i.v
pop.v.v self.click_count
b [end]

:[3]
pushi.e -50
pop.v.i self.click_count
pushi.e 0
conv.i.v
call.i event_user(argc=1)
popz.v

:[end]