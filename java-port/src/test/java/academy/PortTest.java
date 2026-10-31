package academy;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import javax.imageio.ImageIO;
import javax.sound.sampled.*;
import javax.swing.SwingUtilities;

/** Integration checks against packaged resources, both story branches and real save files. */
public final class PortTest {
    private static int assertions;
    private static void check(boolean condition, String message) {
        assertions++; if (!condition) throw new AssertionError(message);
    }
    private static void choices(GameSession session) {
        for (int i = 0; i < 100 && !session.isChoosing(); i++) session.advance();
        check(session.isChoosing(), "Dialogue reaches choices: " + session.node());
    }

    public static void main(String[] args) throws Exception {
        Path output = Paths.get(args[0]); Files.createDirectories(output);
        Assets assets = new Assets(); Story story = new Story();
        int frameCount = 0;
        for (String name : assets.spriteNames()) {
            for (int i = 0; i < assets.frames(name); i++) {
                BufferedImage image = assets.frame(name, i);
                check(image.getWidth() == assets.number(name, "width") && image.getHeight() == assets.number(name, "height"), "Original sprite canvas: " + name + "/" + i);
                frameCount++;
            }
        }
        check(assets.spriteNames().size() == 45 && frameCount == 651, "Complete sprite export");
        for (String name : assets.soundNames()) {
            try (InputStream raw = new BufferedInputStream(Assets.stream(assets.audioPath(name)));
                 AudioInputStream audio = AudioSystem.getAudioInputStream(raw)) {
                check(audio.getFrameLength() > 0 && audio.getFormat().getSampleRate() > 0, "Playable audio metadata: " + name);
                check(AudioFormat.Encoding.PCM_SIGNED.equals(audio.getFormat().getEncoding()) || AudioFormat.Encoding.PCM_UNSIGNED.equals(audio.getFormat().getEncoding()), "Java Sound PCM: " + name);
                byte[] buffer = new byte[8192]; long bytes = 0; int n;
                while ((n = audio.read(buffer)) >= 0) bytes += n;
                check(bytes == audio.getFrameLength() * audio.getFormat().getFrameSize(), "Complete WAV payload: " + name);
            }
        }
        check(assets.soundNames().size() == 28, "Complete sound export");
        for (String language : Story.LANGUAGES) {
            for (String node : Story.DIALOGUES) {
                for (String text : story.lines(node, language)) check(!text.trim().isEmpty(), "Localized dialogue: " + node + "/" + language);
            }
            check(story.lines("Op_1_clase", language).size() == 5, "Fifth line restored in " + language);
            for (int branch = 1; branch <= 2; branch++) {
                GameState state = new GameState(); state.language = language;
                GameSession session = new GameSession(state, story, new Random(1));
                for (String node : Arrays.asList("inicio", "inicio_2", "cosas_lindas")) {
                    check(session.node().equals(node), "Expected main-story node");
                    choices(session);
                    Set<Integer> ids = new HashSet<Integer>(); for (Story.Choice choice : session.choices()) ids.add(choice.id);
                    check(ids.size() == 3 && ids.contains(1), "All shuffled choices preserve identity");
                    check(session.choose(1) == GameSession.Result.CORRECT, "Correct choice advances");
                    check(session.choose(1) == GameSession.Result.NONE, "Double click cannot award twice");
                }
                check(state.lovePoints == 300 && state.damage == 0, "Three original rewards");
                choices(session); session.choose(branch);
                check(session.node().equals("Op_" + branch + "_clase"), "Class choice branch");
                int maximumLine = 0;
                while (!session.node().equals("demo")) { maximumLine = Math.max(maximumLine, session.lineIndex()); session.advance(); }
                check(maximumLine == (branch == 1 ? 4 : 2), "Final dialogue line is reached");
                choices(session);
                check(session.choose(1) == GameSession.Result.EXIT, "Demo exit");
                check(session.choose(2) == GameSession.Result.RESTART, "Demo restart");
                check(state.quest.equals("inicio") && state.lovePoints == 0 && state.lives == 3, "Restart resets game state");
            }
        }
        GameState zero = new GameState(); GameSession retry = new GameSession(zero, story, new Random(2));
        choices(retry); check(retry.choose(2) == GameSession.Result.WRONG, "Wrong answer feedback");
        check(zero.quest.equals("inicio") && retry.node().equals("intenta"), "Transient dialogue is not persisted as quest");
        check(Double.isFinite(zero.health) && zero.lovePoints == 0 && zero.damage == 25, "No zero division at zero points");
        choices(retry); check(retry.node().equals("inicio"), "Retry restores original choices");
        retry.choose(1); check(zero.quest.equals("inicio_2"), "Retry allows progression");
        retry.laugh(); check(retry.node().equals("divertido"), "Portrait interaction");
        for (int i = 0; i < 4; i++) retry.advance();
        check(retry.node().equals("inicio_2") && !retry.temporary(), "Laugh dialogue returns to interrupted conversation");

        GameState boundaries = new GameState(); boundaries.damage = 5; boundaries.correctAnswer();
        check(boundaries.damage == 0, "Damage lower bound");
        boundaries.damage = 90; boundaries.wrongAnswer(); check(boundaries.damage == 100, "Damage upper bound");
        boundaries.health = .58; check(!boundaries.resolveDeath() && boundaries.lives == 3, "Fractional positive health preserves life");
        boundaries.health = 0; check(boundaries.resolveDeath() && boundaries.lives == 2 && boundaries.health == 100, "Actual death respawns once");
        check(!boundaries.resolveDeath(), "Death cannot double-charge life");
        boundaries.lives = 1; boundaries.health = 0; boundaries.resolveDeath();
        check(boundaries.lives == 0 && boundaries.health == 0, "Final death ends game");
        boundaries.regenerate(); check(boundaries.health == 0, "Game over cannot regenerate");
        boundaries.restart(); boundaries.health = 99; boundaries.regenerate(); check(boundaries.health == 100, "Regeneration upper bound");
        boundaries.lovePoints = 499; check(!boundaries.buyCharisma(), "Insufficient funds cannot buy charisma");
        boundaries.lovePoints = 500; check(boundaries.buyCharisma() && boundaries.lovePoints == 0 && boundaries.charisma == 1, "Charisma upgrade rechecks funds");
        check(GamePanel.approach(1, .58, 1) == .58, "HUD animation converges without overshoot");

        Path fixture = Files.createTempDirectory(output, "save-fixture-");
        SaveStore store = new SaveStore(fixture.resolve("java"));
        GameState saved = new GameState(); saved.name = "АНДРЕЙ"; saved.quest = "Op_1_clase"; saved.health = 12.75; saved.muted = true;
        store.save(saved); GameState loaded = store.load();
        check(saved.name.equals(loaded.name) && loaded.health == 12.75 && loaded.quest.equals("Op_1_clase") && loaded.muted, "UTF-8 save round trip");
        Files.write(store.directory().resolve("save.properties"), Arrays.asList("quest=INVALID", "language=INVALID", "health=NaN", "damage=Infinity", "lives=-9"), StandardCharsets.UTF_8);
        loaded = store.load();
        check(loaded.quest.equals("inicio") && loaded.language.equals("EN") && loaded.health == 100 && loaded.damage == 0 && loaded.lives == 0, "Malformed values are normalized");
        Path legacy = fixture.resolve("legacy"); Files.createDirectories(legacy);
        Files.write(legacy.resolve("Interfaz.ini"), Arrays.asList("[Interfaz]", "Idioma=RU", "[Datos]", "Nombre=\"АЛИСА\""), StandardCharsets.UTF_8);
        Files.write(legacy.resolve("Data.ini"), Arrays.asList("[Data]", "Love_points=123", "Health=45.5", "Lifes=2", "[Chaper]", "Quest=clase"), StandardCharsets.UTF_8);
        byte[] before = MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(legacy.resolve("Data.ini")));
        GameState imported = store.importLegacy(legacy);
        check(imported.name.equals("АЛИСА") && imported.lovePoints == 123 && imported.health == 45.5 && imported.quest.equals("clase"), "Original INI import");
        check(Arrays.equals(before, MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(legacy.resolve("Data.ini")))), "Import does not modify original save");

        SwingUtilities.invokeAndWait(() -> {
            GamePanel panel = new GamePanel(assets, story, store, new GameState(), true, () -> { });
            panel.setSize(GamePanel.WIDTH, GamePanel.HEIGHT);
            for (String screen : Arrays.asList("intro", "language", "name", "menu", "history", "game", "secret", "letter")) {
                panel.preview(screen);
                BufferedImage image = new BufferedImage(GamePanel.WIDTH, GamePanel.HEIGHT, BufferedImage.TYPE_INT_RGB);
                Graphics2D graphics = image.createGraphics(); panel.paint(graphics); graphics.dispose();
                try { ImageIO.write(image, "png", output.resolve(screen + ".png").toFile()); }
                catch (IOException ex) { throw new RuntimeException(ex); }
                check(image.getRGB(502, 300) != 0, "Screen renders: " + screen);
            }
            panel.setSize(1340, 850); panel.preview("game");
            BufferedImage resized = new BufferedImage(1340, 850, BufferedImage.TYPE_INT_RGB);
            Graphics2D graphics = resized.createGraphics(); panel.paint(graphics); graphics.dispose();
            try { ImageIO.write(resized, "png", output.resolve("game-resized.png").toFile()); }
            catch (IOException ex) { throw new RuntimeException(ex); }
            panel.stop();
        });
        String summary = "PASS: " + assertions + " assertions; 45 sprites / " + frameCount + " frames; 28 WAV files; 4 languages; both story branches; save round trip and legacy import; 9 rendered previews.\nRuntime: " + System.getProperty("java.version");
        Files.write(output.resolve("result.txt"), summary.getBytes(StandardCharsets.UTF_8));
        System.out.println(summary);
    }
}
