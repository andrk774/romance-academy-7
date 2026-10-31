.localvar 0 arguments

:[0]
push.v self.x
pushi.e 480
cmp.i.v EQ
bf [2]

:[1]
push.v self.interactive
pushi.e 1
cmp.i.v EQ
b [3]

:[2]
push.e 0

:[3]
bf [end]

:[4]
push.v self.no_wrong
pushi.e 0
cmp.i.v EQ
bf [9]

:[5]
push.v self.correcto
pushi.e 1
cmp.i.v EQ
bf [7]

:[6]
pushi.e 2
pop.v.i self.image_index
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 19
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 5
conv.i.v
call.i scr_cat_creation(argc=1)
popz.v
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 1
pop.v.i 23.image_index
call.i scr_save(argc=0)
popz.v
b [8]

:[7]
pushi.e 3
pop.v.i self.image_index
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 18
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
pushi.e 15
conv.i.v
call.i audio_pause_sound(argc=1)
popz.v
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i 22.interactive
pushi.e 2
pop.v.i 23.image_index

:[8]
pushi.e 0
pop.v.i self.interactive
b [end]

:[9]
push.v self.script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
pushi.e 1
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
call.i scr_save(argc=0)
popz.v

:[end]