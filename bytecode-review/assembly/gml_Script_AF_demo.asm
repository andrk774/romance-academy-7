.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Salir"@266
pop.v.s self.opcion_1
push.s "Reiniciar"@267
pop.v.s self.opcion_2
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Get out"@268
pop.v.s self.opcion_1
push.s "Restart"@269
pop.v.s self.opcion_2
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "выход"@270
pop.v.s self.opcion_1
push.s "перезагружать"@271
pop.v.s self.opcion_2
b [7]

:[6]
push.s "saída"@272
pop.v.s self.opcion_1
push.s "reinicialização"@273
pop.v.s self.opcion_2

:[7]
push.s "demo"@162
pop.v.s self.scr
push.v self.scr
push.s ""@138
conv.s.v
push.v self.opcion_2
push.v self.opcion_1
pushi.e 2
conv.i.v
call.i scr_opciones_no_wrong(argc=5)
popz.v
pushi.e 1
pop.v.i 22.interactive

:[end]