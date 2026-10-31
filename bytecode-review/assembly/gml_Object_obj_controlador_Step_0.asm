.localvar 0 arguments

:[0]
push.v self.set_alarm
pushi.e 1
cmp.i.v EQ
bf [2]

:[1]
pushi.e 60
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.set_alarm

:[2]
pushglb.v global.quest
push.s "intenta"@203
cmp.s.v EQ
bt [4]

:[3]
pushglb.v global.quest
push.s "divertido"@310
cmp.s.v EQ
b [5]

:[4]
push.e 1

:[5]
bf [end]

:[6]
push.v self.old_quest
pop.v.v global.quest

:[end]