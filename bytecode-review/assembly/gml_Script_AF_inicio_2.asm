.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Tus intereses."@81
pop.v.s self.opcion_1
push.s "¡¡¡SAMURÁIS!!!"@82
pop.v.s self.opcion_2
push.s "¡CALAMARES!"@83
pop.v.s self.opcion_3
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Your interests."@84
pop.v.s self.opcion_1
push.s " 'Samurais !!!"@85
pop.v.s self.opcion_2
push.s "SQUID"@86
pop.v.s self.opcion_3
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Ваши интересы.'"@87
pop.v.s self.opcion_1
push.s "Самураи !!!"@88
pop.v.s self.opcion_2
push.s "СКВИД"@89
pop.v.s self.opcion_3
b [7]

:[6]
push.s "Seus interesses."@90
pop.v.s self.opcion_1
push.s " 'Samurais !!!"@85
pop.v.s self.opcion_2
push.s "LULA"@91
pop.v.s self.opcion_3

:[7]
push.s "inicio_2"@71
pop.v.s self.scr
push.v self.scr
push.v self.opcion_3
push.v self.opcion_2
push.v self.opcion_1
pushi.e 3
conv.i.v
call.i scr_opciones(argc=5)
popz.v

:[end]