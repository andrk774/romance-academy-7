.localvar 0 arguments

:[0]
pushi.e 0
conv.i.v
call.i draw_set_color(argc=1)
popz.v
push.s "DDLC.py"@345
conv.s.v
call.i file_exists(argc=1)
conv.v.b
bf [2]

:[1]
push.s "DDLC. py = Copiado\nMonika = "@346
push.v self.monika
call.i string(argc=1)
add.v.s
push.s "\nGMS = "@348
add.s.v
push.v self.GMS
call.i string(argc=1)
add.v.v
push.s "\nUnity = "@349
add.s.v
push.v self.Unity
call.i string(argc=1)
add.v.v
push.v self.y
push.v self.x
call.i draw_text(argc=3)
popz.v
b [end]

:[2]
push.s "No copiado"@351
conv.s.v
push.v self.y
push.v self.x
call.i draw_text(argc=3)
popz.v

:[end]