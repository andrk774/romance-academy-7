.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i self.activo
pushi.e 0
pop.v.i self.interactive
push.v self.no_wrong
pushi.e 0
cmp.i.v EQ
bf [5]

:[1]
push.v self.correcto
pushi.e 1
cmp.i.v EQ
bf [3]

:[2]
push.s "A_Correct_bt_"@492
push.v self.scr
add.v.s
pop.v.v self.script
push.v self.script
call.i asset_get_index(argc=1)
call.i script_execute(argc=1)
popz.v
pushi.e 0
pop.v.i 22.activo
pushi.e 0
pop.v.i 22.interactive
b [4]

:[3]
call.i scr_incorrecto(argc=0)
popz.v

:[4]
b [6]

:[5]
pushi.e 0
pop.v.i 22.activo
pushi.e 0
pop.v.i 22.interactive

:[6]
pushi.e 23
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
bf [end]

:[7]
pushi.e 0
pop.v.i 23.image_index

:[end]