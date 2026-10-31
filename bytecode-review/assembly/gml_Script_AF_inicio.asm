.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Por supuesto."@53
pop.v.s self.opcion_1
push.s "¡No puedo esperar!, ¡Tengamos una cita!"@55
pop.v.s self.opcion_2
push.s "¡Hey mira un calamar!"@57
pop.v.s self.opcion_3
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Of course."@59
pop.v.s self.opcion_1
push.s "I can not wait !, Let's have a date!"@60
pop.v.s self.opcion_2
push.s "Hey look a squid!"@61
pop.v.s self.opcion_3
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Конечно."@62
pop.v.s self.opcion_1
push.s "Я не могу ждать!, Давайте дату!"@63
pop.v.s self.opcion_2
push.s "Эй, смотри кальмаров!"@64
pop.v.s self.opcion_3
b [7]

:[6]
push.s "Claro."@65
pop.v.s self.opcion_1
push.s "Eu não posso esperar!, Vamos ter um encontro!"@66
pop.v.s self.opcion_2
push.s "Ei, olha uma lula!"@67
pop.v.s self.opcion_3

:[7]
push.s "inicio"@68
pop.v.s self.scr
push.v self.scr
push.v self.opcion_3
push.v self.opcion_2
push.v self.opcion_1
pushi.e 3
conv.i.v
call.i scr_opciones(argc=5)
popz.v
call.i scr_save(argc=0)
popz.v

:[end]