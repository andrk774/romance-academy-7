package academy;

/** Interface text; story text remains the extracted original. */
public final class Words {
    private Words() { }
    public static String get(String lang, String key) {
        String[] text;
        switch (key) {
            case "start": text = new String[]{"Играть", "Play", "Jugar", "Jogar"}; break;
            case "new": text = new String[]{"Новая игра", "New game", "Nueva partida", "Novo jogo"}; break;
            case "secret": text = new String[]{"Мне повезёт?", "Feeling lucky?", "¿Tengo suerte?", "Estou com sorte?"}; break;
            case "exit": text = new String[]{"Выход", "Exit", "Salir", "Sair"}; break;
            case "menu": text = new String[]{"Меню", "Menu", "Menú", "Menu"}; break;
            case "language": text = new String[]{"Язык", "Language", "Idioma", "Idioma"}; break;
            case "name": text = new String[]{"Как тебя зовут?", "What is your name?", "¿Cómo te llamas?", "Qual é o seu nome?"}; break;
            case "nameHint": text = new String[]{"До 6 символов · Enter — продолжить", "Up to 6 characters · Enter to continue", "Hasta 6 caracteres · Enter para continuar", "Até 6 caracteres · Enter para continuar"}; break;
            case "confirm": text = new String[]{"Продолжить", "Continue", "Continuar", "Continuar"}; break;
            case "back": text = new String[]{"Назад", "Back", "Atrás", "Voltar"}; break;
            case "controls": text = new String[]{"Пробел / щелчок — далее · 1–3 — ответ · Esc — меню · M — звук", "Space / click: next · 1–3: answer · Esc: menu · M: sound", "Espacio / clic: seguir · 1–3: respuesta · Esc: menú · M: sonido", "Espaço / clique: seguir · 1–3: resposta · Esc: menu · M: som"}; break;
            case "points": text = new String[]{"ОЧКИ ЛЮБВИ", "LOVE POINTS", "PUNTOS DE AMOR", "PONTOS DE AMOR"}; break;
            case "charisma": text = new String[]{"ХАРИЗМА", "CHARISMA", "CARISMA", "CARISMA"}; break;
            case "health": text = new String[]{"ЗДОРОВЬЕ", "HEALTH", "SALUD", "SAÚDE"}; break;
            case "lives": text = new String[]{"ЖИЗНИ", "LIVES", "VIDAS", "VIDAS"}; break;
            case "damage": text = new String[]{"УРОН", "DAMAGE", "DAÑO", "DANO"}; break;
            case "power": text = new String[]{"УСИЛЕНИЯ", "POWER UPS", "POWER UPS", "POWER UPS"}; break;
            case "day": text = new String[]{"ДЕНЬ", "DAY", "DÍA", "DIA"}; break;
            case "gameOver": text = new String[]{"Жизни закончились", "No lives remaining", "No quedan vidas", "Não há mais vidas"}; break;
            case "restartConfirm": text = new String[]{"Начать заново? Текущий прогресс будет сброшен.", "Start again? Current progress will be reset.", "¿Empezar de nuevo? Se perderá el progreso actual.", "Recomeçar? O progresso atual será apagado."}; break;
            case "notLucky": text = new String[]{"Не в этот раз. Попробуй ещё!", "Not this time. Try again!", "Esta vez no. ¡Inténtalo otra vez!", "Desta vez não. Tente novamente!"}; break;
            case "letter": text = new String[]{"Письмо от GIFfany", "A letter from GIFfany", "Una carta de GIFfany", "Uma carta de GIFfany"}; break;
            case "saveError": text = new String[]{"Не удалось сохранить игру", "Could not save the game", "No se pudo guardar", "Não foi possível salvar"}; break;
            case "import": text = new String[]{"Импорт сохранения", "Import save", "Importar partida", "Importar jogo"}; break;
            case "soundOn": text = new String[]{"Звук: вкл.", "Sound: on", "Sonido: sí", "Som: sim"}; break;
            case "soundOff": text = new String[]{"Звук: выкл.", "Sound: off", "Sonido: no", "Som: não"}; break;
            default: return key;
        }
        int i = Story.LANGUAGES.indexOf(lang);
        return text[i < 0 ? 1 : i];
    }
}
