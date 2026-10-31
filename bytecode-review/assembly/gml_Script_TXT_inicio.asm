.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "¡Oh!, ¿Hola que tal?"@31
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Mi nombre es Giffany."@32
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Soy una estudiante universitaria."@33
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "¿Me ayudarías a cargar mis libros?"@34
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Oh !, Hello how are you?"@35
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "My name is Giffany."@36
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "I am a university student."@37
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "You help me to carry my books?"@38
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "О!, Привет, как ты?"@39
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Меня зовут Giffany."@40
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Я студент колледжа."@41
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Помоги мне нести мои книги?"@42
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[6]
push.s "Oh!, Olá, como vai você?"@43
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Meu nome é Giffany."@44
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Eu sou um estudante universitário."@45
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Você me ajudar a carregar meus livros?"@46
pushi.e -1
pushi.e 3
pop.v.s [array]self.text

:[7]
pushi.e 0
pop.v.i self.voz
pushi.e 3
pop.v.i self.final
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [9]

:[8]
pushi.e 7
pop.v.i self.fuente
b [10]

:[9]
pushi.e 6
pop.v.i self.fuente

:[10]
push.d 0.25
pop.v.d self.velocidad
pushi.e 0
pushi.e -1
pushi.e 0
pop.v.i [array]self.sonido
pushi.e 1
pushi.e -1
pushi.e 1
pop.v.i [array]self.sonido
pushi.e 2
pushi.e -1
pushi.e 2
pop.v.i [array]self.sonido
pushi.e 3
pushi.e -1
pushi.e 3
pop.v.i [array]self.sonido
pushi.e 0
pop.v.i self.saltar
pushi.e 1
pop.v.i self.chibi
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
call.i audio_exists(argc=1)
conv.v.b
bf [11]

:[11]
push.v self.scr
pop.v.v self.AF
call.i scr_save(argc=0)
popz.v
pushi.e 1
pop.v.i self.comenzar

:[end]