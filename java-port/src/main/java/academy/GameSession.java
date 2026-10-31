package academy;

import java.util.*;

/** Dialogue state machine, independent of rendering, files and audio. */
public final class GameSession {
    public enum Result { NONE, CORRECT, WRONG, EXIT, RESTART }
    public final GameState state;
    private final Story story;
    private final Random random;
    private String node;
    private List<String> lines;
    private List<Story.Choice> choices;
    private int line;
    private double characters, finishedTime, regenTime, upgradeTime = -1;
    private boolean choicesReady;
    private Resume resume;
    public long revision;

    private static final class Resume {
        String node; int line; double characters; boolean ready;
        List<Story.Choice> choices;
    }

    public GameSession(GameState state, Story story, Random random) {
        this.state = state; this.story = story; this.random = random;
        state.normalize(); enter(state.quest);
    }

    private void enter(String next) {
        node = next; lines = story.lines(node, state.language);
        choices = story.choices(node, state.language, random);
        line = 0; characters = finishedTime = 0; choicesReady = false;
    }

    public String node() { return node; }
    public int lineIndex() { return line; }
    public int lineCount() { return lines.size(); }
    public boolean isTyping() { return characters < currentText().codePointCount(0, currentText().length()); }
    public boolean isChoosing() { return choicesReady && !gameOver(); }
    public boolean gameOver() { return state.lives <= 0; }
    public boolean temporary() { return resume != null; }
    public List<Story.Choice> choices() { return Collections.unmodifiableList(choices); }
    public String currentText() { return lines.get(line); }
    public String visibleText() {
        String full = currentText();
        int count = Math.min(full.codePointCount(0, full.length()), (int)characters);
        return full.substring(0, full.offsetByCodePoints(0, count));
    }

    public void tick(double seconds) {
        if (gameOver()) return;
        double dt = Math.max(0, Math.min(.1, seconds));
        int count = currentText().codePointCount(0, currentText().length());
        characters = Math.min(count, characters + dt * 30);
        if (!isTyping()) {
            finishedTime += dt;
            if (line == lines.size() - 1) {
                if (!choices.isEmpty() && finishedTime >= .35) choicesReady = true;
                if (resume != null && finishedTime >= 1.0) resumeDialogue();
            }
        }
        regenTime += dt;
        if (regenTime >= 30) {
            regenTime -= 30;
            double before = state.health; state.regenerate();
            if (before != state.health) revision++;
        }
        if (state.lovePoints >= 500) {
            if (upgradeTime < 0) upgradeTime = 1;
            upgradeTime -= dt;
            if (upgradeTime <= 0) { if (state.buyCharisma()) revision++; upgradeTime = -1; }
        } else upgradeTime = -1;
    }

    public void advance() {
        if (gameOver() || choicesReady) return;
        if (isTyping()) {
            characters = currentText().codePointCount(0, currentText().length());
            finishedTime = 0; return;
        }
        if (line < lines.size() - 1) { line++; characters = finishedTime = 0; return; }
        if (resume != null) { resumeDialogue(); return; }
        if (!choices.isEmpty()) { choicesReady = true; return; }
        state.quest = Story.next(node, 0); revision++; enter(state.quest);
    }

    public Result choose(int choiceId) {
        if (!isChoosing()) return Result.NONE;
        boolean present = false;
        for (Story.Choice choice : choices) if (choice.id == choiceId) present = true;
        if (!present) return Result.NONE;
        if ("demo".equals(node)) {
            if (choiceId == 1) return Result.EXIT;
            state.restart(); revision++; enter(state.quest); return Result.RESTART;
        }
        if (Story.scored(node)) {
            if (choiceId != 1) {
                state.wrongAnswer(); state.resolveDeath(); revision++;
                if (!gameOver()) interrupt("intenta");
                return Result.WRONG;
            }
            state.correctAnswer();
        }
        state.quest = Story.next(node, choiceId); revision++; enter(state.quest);
        return Result.CORRECT;
    }

    public void laugh() {
        if (resume == null && !gameOver() && !"inicio".equals(node) && !"demo".equals(node)) interrupt("divertido");
    }

    private void interrupt(String temporary) {
        Resume saved = new Resume();
        saved.node = node; saved.line = line; saved.characters = characters;
        saved.ready = choicesReady; saved.choices = choices;
        resume = saved; enter(temporary);
    }

    private void resumeDialogue() {
        Resume saved = resume; resume = null;
        enter(saved.node); line = saved.line; characters = saved.characters;
        choicesReady = saved.ready; choices = saved.choices;
    }
}
