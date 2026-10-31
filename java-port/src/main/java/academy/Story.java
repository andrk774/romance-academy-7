package academy;

import java.util.*;

/** Original dialogue and choice identities; display order may be shuffled. */
public final class Story {
    public static final List<String> LANGUAGES = Collections.unmodifiableList(Arrays.asList("RU", "EN", "ES", "PT"));
    public static final List<String> QUESTS = Collections.unmodifiableList(Arrays.asList(
            "inicio", "inicio_2", "cosas_lindas", "clase", "Op_1_clase", "Op_2_clase", "demo"));
    public static final List<String> DIALOGUES = Collections.unmodifiableList(Arrays.asList(
            "inicio", "inicio_2", "cosas_lindas", "clase", "Op_1_clase", "Op_2_clase", "demo", "intenta", "divertido"));
    private final Properties text = Assets.properties("/story.properties");

    public static final class Choice {
        public final int id;
        public final String text;
        Choice(int id, String text) { this.id = id; this.text = text; }
    }

    public List<String> lines(String quest, String language) {
        String prefix = quest + "." + language + ".";
        String count = text.getProperty(prefix + "lines");
        if (count == null) throw new IllegalArgumentException("Missing dialogue: " + prefix);
        List<String> result = new ArrayList<String>();
        for (int i = 0; i < Integer.parseInt(count); i++) {
            String line = text.getProperty(prefix + "line." + i);
            if (line == null) throw new IllegalStateException("Missing line " + prefix + i);
            result.add(line);
        }
        return result;
    }

    public List<Choice> choices(String quest, String language, Random random) {
        List<Choice> choices = new ArrayList<Choice>();
        for (int i = 1; i <= 3; i++) {
            String value = text.getProperty(quest + "." + language + ".choice." + i);
            if (value != null) choices.add(new Choice(i, value));
        }
        Collections.shuffle(choices, random);
        return choices;
    }

    public static boolean scored(String quest) {
        return "inicio".equals(quest) || "inicio_2".equals(quest) || "cosas_lindas".equals(quest);
    }

    public static String next(String quest, int choiceId) {
        if (scored(quest)) {
            if (choiceId != 1) return quest;
            if ("inicio".equals(quest)) return "inicio_2";
            if ("inicio_2".equals(quest)) return "cosas_lindas";
            return "clase";
        }
        if ("clase".equals(quest) && (choiceId == 1 || choiceId == 2)) return "Op_" + choiceId + "_clase";
        if ("Op_1_clase".equals(quest) || "Op_2_clase".equals(quest)) return "demo";
        throw new IllegalArgumentException("No transition from " + quest + " for choice " + choiceId);
    }
}
