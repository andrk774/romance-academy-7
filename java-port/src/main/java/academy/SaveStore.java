package academy;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** Separate Java saves; original GameMaker files are imported read-only. */
public final class SaveStore {
    private final Path directory;
    public SaveStore(Path directory) { this.directory = directory; }
    public Path directory() { return directory; }

    public static Path defaultDirectory() {
        String local = System.getenv("LOCALAPPDATA");
        return local != null && !local.isEmpty() ? Paths.get(local, "RomanceAcademy7Java")
                : Paths.get(System.getProperty("user.home"), ".romance-academy-7-java");
    }

    public GameState load() throws IOException {
        Path path = directory.resolve("save.properties");
        if (!Files.exists(path)) return new GameState();
        Properties p = new Properties();
        try (Reader reader = Files.newBufferedReader(path, StandardCharsets.UTF_8)) {
            p.load(reader);
        } catch (IllegalArgumentException ex) { throw new IOException("Invalid save file: " + path, ex); }
        return fromProperties(p);
    }

    private GameState fromProperties(Properties p) {
        GameState s = new GameState();
        s.language = p.getProperty("language", "RU"); s.name = p.getProperty("name", "");
        s.quest = p.getProperty("quest", "inicio");
        s.lovePoints = integer(p, "lovePoints", 0); s.charisma = integer(p, "charisma", 0);
        s.powerUps = integer(p, "powerUps", 0); s.combo = integer(p, "combo", 0);
        s.lives = integer(p, "lives", 3); s.day = integer(p, "day", 1); s.hour = integer(p, "hour", 7);
        s.minutes = integer(p, "minutes", 0); s.chapter = integer(p, "chapter", 1);
        s.health = decimal(p, "health", 100); s.damage = decimal(p, "damage", 0);
        s.muted = Boolean.parseBoolean(p.getProperty("muted", "false"));
        s.normalize(); return s;
    }

    public void save(GameState s) throws IOException {
        s.normalize();
        Files.createDirectories(directory);
        Properties p = new Properties();
        p.setProperty("format", "1"); p.setProperty("language", s.language); p.setProperty("name", s.name);
        p.setProperty("quest", s.quest); p.setProperty("lovePoints", "" + s.lovePoints);
        p.setProperty("charisma", "" + s.charisma); p.setProperty("powerUps", "" + s.powerUps);
        p.setProperty("combo", "" + s.combo); p.setProperty("lives", "" + s.lives);
        p.setProperty("day", "" + s.day); p.setProperty("hour", "" + s.hour);
        p.setProperty("minutes", "" + s.minutes); p.setProperty("chapter", "" + s.chapter);
        p.setProperty("health", "" + s.health); p.setProperty("damage", "" + s.damage);
        p.setProperty("muted", "" + s.muted);
        Path tmp = Files.createTempFile(directory, "save-", ".tmp");
        try {
            try (Writer writer = Files.newBufferedWriter(tmp, StandardCharsets.UTF_8)) { p.store(writer, "Romance Academy 7 Java"); }
            Path target = directory.resolve("save.properties");
            try { Files.move(tmp, target, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE); }
            catch (AtomicMoveNotSupportedException ex) { Files.move(tmp, target, StandardCopyOption.REPLACE_EXISTING); }
        } finally { Files.deleteIfExists(tmp); }
    }

    public GameState importLegacy(Path legacyDirectory) throws IOException {
        Properties old = new Properties();
        readIni(legacyDirectory.resolve("Interfaz.ini"), old);
        readIni(legacyDirectory.resolve("Data.ini"), old);
        Properties converted = new Properties();
        String[][] keys = {{"Interfaz.Idioma", "language"}, {"Datos.Nombre", "name"},
                {"Chaper.Quest", "quest"}, {"Chaper.Chaper", "chapter"}, {"Data.Combo", "combo"},
                {"Data.Love_points", "lovePoints"}, {"Data.Health", "health"}, {"Data.Lifes", "lives"},
                {"Data.Charisma", "charisma"}, {"Data.Damage", "damage"}, {"Data.Power_ups", "powerUps"},
                {"Data.Day", "day"}, {"Data.Hour", "hour"}, {"Data.Minutes", "minutes"}};
        for (String[] key : keys) if (old.containsKey(key[0])) converted.setProperty(key[1], old.getProperty(key[0]));
        if (converted.isEmpty()) throw new IOException("No GameMaker save data in " + legacyDirectory);
        return fromProperties(converted);
    }

    private static void readIni(Path file, Properties output) throws IOException {
        if (!Files.exists(file)) return;
        String section = "";
        for (String raw : Files.readAllLines(file, StandardCharsets.UTF_8)) {
            String line = raw.replace("\uFEFF", "").trim();
            if (line.isEmpty() || line.startsWith(";") || line.startsWith("#")) continue;
            if (line.startsWith("[") && line.endsWith("]")) { section = line.substring(1, line.length() - 1); continue; }
            int eq = line.indexOf('=');
            if (eq < 0) continue;
            String value = line.substring(eq + 1).trim();
            if (value.length() >= 2 && value.startsWith("\"") && value.endsWith("\"")) value = value.substring(1, value.length() - 1);
            output.setProperty(section + "." + line.substring(0, eq).trim(), value);
        }
    }

    private static int integer(Properties p, String key, int fallback) {
        double value = decimal(p, key, fallback);
        return Double.isNaN(value) || Double.isInfinite(value) ? fallback : (int)value;
    }
    private static double decimal(Properties p, String key, double fallback) {
        try { return Double.parseDouble(p.getProperty(key, "" + fallback)); }
        catch (NumberFormatException ex) { return fallback; }
    }
}
