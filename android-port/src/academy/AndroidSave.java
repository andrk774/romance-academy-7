package academy;

import android.content.Context;
import android.content.SharedPreferences;

/** App-private, lifecycle-safe save storage. No storage permission is necessary. */
public final class AndroidSave {
    private final SharedPreferences preferences;
    public AndroidSave(Context context) { preferences = context.getSharedPreferences("game", Context.MODE_PRIVATE); }
    public GameState load() {
        GameState s = new GameState();
        s.language = preferences.getString("language", "RU"); s.name = preferences.getString("name", "");
        s.quest = preferences.getString("quest", "inicio"); s.muted = preferences.getBoolean("muted", false);
        s.lovePoints = preferences.getInt("lovePoints", 0); s.charisma = preferences.getInt("charisma", 0);
        s.powerUps = preferences.getInt("powerUps", 0); s.combo = preferences.getInt("combo", 0);
        s.lives = preferences.getInt("lives", 3); s.day = preferences.getInt("day", 1);
        s.hour = preferences.getInt("hour", 7); s.minutes = preferences.getInt("minutes", 0);
        s.chapter = preferences.getInt("chapter", 1);
        s.health = readDouble("health", 100); s.damage = readDouble("damage", 0);
        s.normalize(); return s;
    }
    private double readDouble(String key, double fallback) {
        try { return Double.parseDouble(preferences.getString(key, "" + fallback)); }
        catch (NumberFormatException e) { return fallback; }
    }
    public void save(GameState s) {
        s.normalize();
        preferences.edit().putString("language", s.language).putString("name", s.name).putString("quest", s.quest)
            .putBoolean("muted", s.muted).putInt("lovePoints", s.lovePoints).putInt("charisma", s.charisma)
            .putInt("powerUps", s.powerUps).putInt("combo", s.combo).putInt("lives", s.lives)
            .putInt("day", s.day).putInt("hour", s.hour).putInt("minutes", s.minutes).putInt("chapter", s.chapter)
            .putString("health", "" + s.health).putString("damage", "" + s.damage).apply();
    }
}
