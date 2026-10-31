.localvar 0 arguments
.localvar 1 text 112

:[0]
pushbltn.v self.room
pushi.e 5
cmp.i.v EQ
bf [2]

:[1]
pushi.e 17
conv.i.v
push.s "Dialoge"@201
conv.s.v
pushi.e 148
conv.i.v
pushi.e 160
conv.i.v
call.i instance_create_layer(argc=4)
pop.v.v local.text
pushglb.v global.quest
pushloc.v local.text
conv.v.i
pop.v.v [stacktop]self.scr

:[2]
pushi.e 1
pop.v.i global.textbox
pushglb.v global.quest
pop.v.v self.old_quest

:[end]