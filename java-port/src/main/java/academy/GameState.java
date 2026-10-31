package academy;

/** Port of scr_points/load/save; display animation never changes these values. */
public final class GameState {
    public String language = "RU";
    public String name = "";
    public String quest = "inicio";
    public int lovePoints, charisma, powerUps, combo;
    public int lives = 3, day = 1, hour = 7, minutes, chapter = 1;
    public double health = 100, damage;
    public boolean muted;

    public void restart() {
        quest = "inicio";
        lovePoints = charisma = powerUps = combo = minutes = 0;
        lives = 3; day = chapter = 1; hour = 7; health = 100; damage = 0;
    }

    public void normalize() {
        if (!Story.LANGUAGES.contains(language)) language = "EN";
        if (!Story.QUESTS.contains(quest)) quest = "inicio";
        if (name == null) name = "";
        name = name.replaceAll("[\\p{Cntrl}]", "").trim();
        int count = name.codePointCount(0, name.length());
        if (count > 6) name = name.substring(0, name.offsetByCodePoints(0, 6));
        lovePoints = Math.max(0, Math.min(1000000, lovePoints));
        charisma = Math.max(0, Math.min(1000, charisma));
        powerUps = Math.max(0, Math.min(1000, powerUps));
        lives = Math.max(0, Math.min(99, lives));
        health = finiteClamp(health, 0, 100, 100);
        damage = finiteClamp(damage, 0, 100, 0);
        day = Math.max(1, day); hour = Math.max(0, Math.min(23, hour));
        minutes = Math.max(0, Math.min(59, minutes)); chapter = Math.max(1, chapter);
    }

    public void correctAnswer() {
        normalize();
        double reward = Math.floor(100 * (1 + charisma * .1) - 100 * damage / 100 * (powerUps + 1));
        lovePoints = (int)Math.max(0, Math.min(1000000, lovePoints + reward));
        damage = Math.max(0, damage - 10);
        normalize();
    }

    public void wrongAnswer() {
        normalize();
        int before = lovePoints;
        if (before > 0) {
            double delta = Math.floor(-before * .10 * (1 + damage / 100));
            lovePoints = Math.max(0, (int)(before + delta));
            double lostFraction = (before - lovePoints) / (double)before;
            health -= health * lostFraction * (1 + damage / 100);
        } else {
            health -= damage * .25;
        }
        damage = Math.min(100, damage + 25);
        normalize();
    }

    /** Returns true only when an actual death occurred. */
    public boolean resolveDeath() {
        if (health > 0 || lives <= 0) return false;
        lives--;
        damage = 0; charisma = 0;
        if (lives > 0) health = 100;
        return true;
    }

    public void regenerate() {
        if (damage == 0 && health > 0 && lives > 0) health = Math.min(100, health + 5);
    }

    public boolean buyCharisma() {
        if (lovePoints < 500 || lives <= 0) return false;
        lovePoints -= 500; charisma++;
        return true;
    }

    private static double finiteClamp(double v, double min, double max, double fallback) {
        return Double.isNaN(v) || Double.isInfinite(v) ? fallback : Math.max(min, Math.min(max, v));
    }
}
