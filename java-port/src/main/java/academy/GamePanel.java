package academy;

import java.awt.*;
import java.awt.datatransfer.DataFlavor;
import java.awt.event.*;
import java.awt.geom.AffineTransform;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.List;
import javax.swing.*;

/** Java2D presentation of the original menu, story, HUD and secret scene. */
public final class GamePanel extends JPanel implements KeyListener, MouseListener, MouseMotionListener {
    private static final long serialVersionUID = 1L;
    public static final int WIDTH = 1005, HEIGHT = 600;
    enum Screen { INTRO, LANGUAGE, NAME, MENU, HISTORY, GAME, SECRET, LETTER }
    private static final Color INK = new Color(72, 25, 91), PINK = new Color(255, 94, 211);
    private final Assets assets;
    private final Story story;
    private final SaveStore saves;
    private final Audio audio;
    private final Runnable quit;
    private final Random random = new Random();
    private GameState state;
    private GameSession session;
    private Screen screen = Screen.INTRO;
    private final List<Button> buttons = new ArrayList<Button>();
    private final List<Particle> particles = new ArrayList<Particle>();
    private final javax.swing.Timer timer;
    private double elapsed, totalTime, toastTime;
    private String toast = "", enteredName = "", letter = "";
    private boolean changingLanguage, saveFailed, specialShown;
    private int mouseX = -1, mouseY = -1, portraitClicks;
    private long lastTime = System.nanoTime(), savedRevision;
    private double shownPoints, shownHealth;

    private static final class Button {
        final Rectangle bounds; final Runnable action;
        Button(Rectangle bounds, Runnable action) { this.bounds = bounds; this.action = action; }
    }
    private static final class Particle {
        double x, y, speed; final String sprite;
        Particle(double x, double y, double speed, String sprite) { this.x = x; this.y = y; this.speed = speed; this.sprite = sprite; }
    }

    public GamePanel(Assets assets, Story story, SaveStore saves, GameState state, boolean noAudio, Runnable quit) {
        this.assets = assets; this.story = story; this.saves = saves; this.state = state; this.quit = quit;
        this.audio = new Audio(assets, noAudio); audio.mute(state.muted);
        setPreferredSize(new Dimension(WIDTH, HEIGHT)); setMinimumSize(new Dimension(670, 400));
        setBackground(Color.BLACK); setFocusable(true);
        addKeyListener(this); addMouseListener(this); addMouseMotionListener(this);
        try (InputStream in = Assets.stream("/misc/love u.txt")) {
            ByteArrayOutputStream out = new ByteArrayOutputStream(); byte[] bytes = new byte[4096]; int n;
            while ((n = in.read(bytes)) != -1) out.write(bytes, 0, n);
            letter = new String(out.toByteArray(), StandardCharsets.UTF_8);
        } catch (IOException ex) { letter = "ATT: GIFfany ~ \u2665"; }
        timer = new javax.swing.Timer(16, e -> update());
    }

    public void start() { lastTime = System.nanoTime(); timer.start(); audio.effect("snd_2000fx"); requestFocusInWindow(); }
    public void stop() { timer.stop(); audio.close(); }
    public void saveAndStop() { save(); stop(); }

    private String word(String key) { return Words.get(state.language, key); }

    private void update() {
        long now = System.nanoTime();
        double dt = Math.max(0, Math.min(.1, (now - lastTime) / 1_000_000_000.0)); lastTime = now;
        elapsed += dt; totalTime += dt; toastTime = Math.max(0, toastTime - dt);
        if (screen == Screen.INTRO && elapsed >= 3) setScreen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
        if (screen == Screen.HISTORY && elapsed >= 10) beginGame();
        if (screen == Screen.GAME && session != null) {
            session.tick(dt);
            shownPoints = approach(shownPoints, state.lovePoints, dt * 90);
            shownHealth = approach(shownHealth, state.health, dt * 50);
            if (savedRevision != session.revision) { save(); savedRevision = session.revision; }
        }
        if (screen == Screen.SECRET) {
            if (elapsed >= 5 && elapsed - dt < 5) audio.effect("ES".equals(state.language) ? "snd_no_soy" : "snd_no_soy_en");
            if (elapsed >= 7.2 && elapsed - dt < 7.2) audio.effect("ES".equals(state.language) ? "snd_special" : "snd_special_en");
            if (elapsed >= 10 && !specialShown) { specialShown = true; audio.effect("snd_ladridos"); showSecretMessages(); }
            if (elapsed >= 12 && elapsed - dt < 12) audio.effect("ES".equals(state.language) ? "snd_programers" : "snd_programers_en");
            if (elapsed >= 27) setScreen(Screen.MENU);
        }
        Iterator<Particle> iter = particles.iterator();
        while (iter.hasNext()) { Particle p = iter.next(); p.y += p.speed * dt; if (p.y > HEIGHT + 200) iter.remove(); }
        repaint();
    }

    static double approach(double current, double target, double step) {
        return current < target ? Math.min(target, current + step) : Math.max(target, current - step);
    }

    private void setScreen(Screen next) {
        screen = next; elapsed = 0; particles.clear();
        if (next == Screen.MENU) audio.music("mus_menu");
        else if (next == Screen.LANGUAGE || next == Screen.NAME) audio.music("mus_menu_len");
        else if (next == Screen.HISTORY) audio.music("mus_history");
        else if (next == Screen.GAME) audio.music("mus_game");
        else if (next == Screen.SECRET) { specialShown = false; audio.music("snd_fondo_frame"); }
        else audio.music("");
        repaint();
    }

    private void beginGame() {
        session = new GameSession(state, story, random); savedRevision = session.revision;
        shownPoints = state.lovePoints; shownHealth = state.health; portraitClicks = 0;
        setScreen(Screen.GAME); save();
    }

    private void save() {
        try { saves.save(state); saveFailed = false; }
        catch (IOException ex) {
            if (!saveFailed) { notifyUser(word("saveError") + ": " + ex.getMessage()); System.err.println(ex); }
            saveFailed = true;
        }
    }

    private void notifyUser(String message) { toast = message; toastTime = 5; }
    private void toggleSound() { state.muted = !state.muted; audio.mute(state.muted); save(); repaint(); }

    private void choose(int choiceId) {
        GameSession.Result result = session.choose(choiceId);
        if (result == GameSession.Result.NONE) return;
        if (result == GameSession.Result.WRONG) audio.effect("snd_fail");
        if (result == GameSession.Result.CORRECT) {
            audio.effect("snd_correct");
            particles.add(new Particle(350, -100, 330, "spr_cato"));
            for (int i = 0; i < 15; i++) particles.add(new Particle(120 + random.nextInt(600), -100 - random.nextInt(250), 260 + random.nextInt(150), "spr_moneda"));
        }
        if (result == GameSession.Result.EXIT) setScreen(Screen.LETTER);
        if (result == GameSession.Result.RESTART) setScreen(Screen.HISTORY);
        save(); savedRevision = session.revision;
    }

    private void newGame() {
        if (JOptionPane.showConfirmDialog(this, word("restartConfirm"), "Romance Academy 7", JOptionPane.YES_NO_OPTION) != JOptionPane.YES_OPTION) return;
        state.restart(); save(); setScreen(Screen.HISTORY);
    }

    private void selectLanguage(String language) {
        state.language = language;
        if (changingLanguage && !state.name.isEmpty()) { changingLanguage = false; save(); setScreen(Screen.MENU); }
        else { enteredName = state.name; setScreen(Screen.NAME); }
    }

    private void confirmName() {
        String cleaned = enteredName.trim();
        if (cleaned.isEmpty()) { audio.effect("snd_error"); return; }
        state.name = cleaned.toUpperCase(Locale.ROOT); state.normalize(); save();
        audio.effect("snd_select"); setScreen(Screen.MENU);
    }

    private void importSave() {
        JFileChooser chooser = new JFileChooser(); chooser.setFileSelectionMode(JFileChooser.DIRECTORIES_ONLY);
        chooser.setDialogTitle(word("import"));
        String local = System.getenv("LOCALAPPDATA");
        if (local != null) chooser.setCurrentDirectory(Paths.get(local, "Academy_of_Romance_7").toFile());
        if (chooser.showOpenDialog(this) != JFileChooser.APPROVE_OPTION) return;
        try {
            GameState imported = saves.importLegacy(chooser.getSelectedFile().toPath());
            state = imported; audio.mute(state.muted); save();
            setScreen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
        } catch (IOException ex) { JOptionPane.showMessageDialog(this, ex.getMessage(), word("import"), JOptionPane.ERROR_MESSAGE); }
    }

    private void showSecretMessages() {
        // Java replacement for the original BAT, text and GIF windows.
        JDialog dialog = new JDialog(SwingUtilities.getWindowAncestor(this), word("letter"), Dialog.ModalityType.MODELESS);
        JTabbedPane tabs = new JTabbedPane();
        JTextArea text = new JTextArea(letter); text.setEditable(false); text.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 10));
        tabs.addTab("\u2665", new JScrollPane(text));
        java.net.URL gif = GamePanel.class.getResource("/misc/eye.gif");
        if (gif != null) tabs.addTab("GIFfany", new JScrollPane(new JLabel(new ImageIcon(gif))));
        JLabel greeting = new JLabel("ES".equals(state.language) ? "Hola~ ^^ <3" : "Hi~ ^^ <3", SwingConstants.CENTER);
        greeting.setFont(new Font(Font.SANS_SERIF, Font.BOLD, 36)); tabs.addTab("Hi~", greeting);
        dialog.setContentPane(tabs); dialog.setSize(760, 400); dialog.setLocationRelativeTo(this);
        dialog.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE); dialog.setVisible(true);
    }

    @Override protected void paintComponent(Graphics graphics) {
        super.paintComponent(graphics);
        Graphics2D g = (Graphics2D)graphics.create();
        double scale = Math.min(getWidth() / (double)WIDTH, getHeight() / (double)HEIGHT);
        g.translate((getWidth() - WIDTH * scale) / 2, (getHeight() - HEIGHT * scale) / 2); g.scale(scale, scale);
        g.clipRect(0, 0, WIDTH, HEIGHT);
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        buttons.clear();
        switch (screen) {
            case INTRO: drawIntro(g); break;
            case LANGUAGE: drawLanguage(g); break;
            case NAME: drawName(g); break;
            case MENU: drawMenu(g); break;
            case HISTORY: drawHistory(g); break;
            case GAME: drawGame(g); break;
            case SECRET: drawSecret(g); break;
            case LETTER: drawLetter(g); break;
            default: break;
        }
        if (screen != Screen.INTRO) {
            smallButton(g, 12, 10, 140, state.muted ? word("soundOff") : word("soundOn"), () -> toggleSound());
            if (screen != Screen.MENU && screen != Screen.LANGUAGE && screen != Screen.NAME)
                smallButton(g, 863, 10, 130, word("menu"), () -> { save(); setScreen(Screen.MENU); });
        }
        if (toastTime > 0) {
            g.setColor(new Color(45, 20, 56, 235)); g.fillRoundRect(120, 546, 765, 42, 16, 16);
            centered(g, toast, 502, 572, 15, Color.WHITE);
        }
        g.dispose();
    }

    private void drawIntro(Graphics2D g) {
        g.setColor(Color.WHITE); g.fillRect(0, 0, WIDTH, HEIGHT);
        assets.draw(g, "spr_2000", (int)(elapsed * 30), 502, 280, 2);
        centered(g, "Romance Academy 7", 502, 500, 25, INK);
        centered(g, "Java Edition", 502, 534, 15, INK);
    }

    private void pattern(Graphics2D g) {
        // Bound both loops independently of play time (original movement bug).
        int offset = -(int)((totalTime * 15) % 138);
        for (int x = offset; x < WIDTH; x += 138)
            for (int y = offset; y < HEIGHT; y += 138) assets.stretch(g, "spr_background", 0, x, y, 138, 138);
    }

    private void drawMenu(Graphics2D g) {
        assets.stretch(g, "spr_menu", (int)(totalTime * 8), 0, 0, WIDTH, HEIGHT);
        g.setColor(new Color(255, 236, 252, 200)); g.fillRoundRect(318, 321, 370, 242, 24, 24);
        button(g, 348, 337, 310, 44, word("start") + (state.name.isEmpty() ? "" : " · " + state.name), () -> setScreen(Screen.HISTORY));
        button(g, 348, 391, 310, 44, word("new"), () -> newGame());
        button(g, 348, 445, 310, 44, word("secret"), () -> {
            if (random.nextInt(11) == 7) setScreen(Screen.SECRET);
            else { audio.effect("snd_error"); notifyUser(word("notLucky")); }
        });
        button(g, 348, 499, 310, 44, word("exit"), () -> quit.run());
        smallButton(g, 12, 554, 140, word("language"), () -> { changingLanguage = true; setScreen(Screen.LANGUAGE); });
        smallButton(g, 788, 554, 205, word("import"), () -> importSave());
    }

    private void drawLanguage(Graphics2D g) {
        pattern(g); card(g, 35, 100, 935, 405);
        centered(g, "Выберите язык / Choose a language", 502, 165, 29, INK);
        String[] languages = {"ES", "EN", "RU", "PT"};
        String[] labels = {"Español", "English", "Русский", "Português"};
        for (int i = 0; i < 4; i++) {
            final String language = languages[i]; int x = 142 + i * 240;
            assets.draw(g, "spr_flags", i, x, 285, 1.7);
            button(g, x - 103, 370, 206, 50, labels[i], () -> selectLanguage(language));
        }
        if (changingLanguage) button(g, 402, 438, 200, 44, word("back"), () -> setScreen(Screen.MENU));
    }

    private void drawName(Graphics2D g) {
        pattern(g); card(g, 190, 110, 625, 380);
        centered(g, word("name"), 502, 190, 32, INK);
        g.setColor(Color.WHITE); g.fillRoundRect(265, 232, 475, 75, 12, 12);
        centered(g, enteredName.toUpperCase(Locale.ROOT) + ((int)(elapsed * 2) % 2 == 0 ? "|" : ""), 502, 284, 36, INK);
        centered(g, word("nameHint"), 502, 345, 18, INK);
        button(g, 352, 392, 300, 54, word("confirm"), () -> confirmName());
    }

    private void drawHistory(Graphics2D g) {
        assets.stretch(g, "spr_hi_bg", (int)(elapsed * 15), 0, 0, WIDTH, HEIGHT);
        g.setColor(new Color(255, 245, 255, 208)); g.fillRoundRect(120, 215, 765, 160, 20, 20);
        String first, second;
        if ("RU".equals(state.language)) { first = "Когда цветут вишневые лепестки Академии Романтики…"; second = "Всё может случиться."; }
        else if ("ES".equals(state.language)) { first = "Cuando los pétalos de los cerezos de la academia del romance florecen…"; second = "Todo puede pasar."; }
        else if ("PT".equals(state.language)) { first = "Quando as pétalas da Academia de Romance florescem…"; second = "Tudo pode acontecer."; }
        else { first = "When the cherry petals of Romance Academy bloom…"; second = "Anything can happen."; }
        wrapped(g, elapsed < 5 ? first : second, 160, 260, 685, 30, 28, INK, true);
        button(g, 352, 492, 300, 50, word("confirm"), () -> beginGame());
    }

    private void drawGame(Graphics2D g) {
        pattern(g);
        assets.stretch(g, "spr_game_bg", 0, 108, 48, 648, 450);
        Shape originalClip = g.getClip(); g.clipRect(108, 48, 648, 450);
        drawCharacter(g);
        for (Particle p : particles) assets.draw(g, p.sprite, (int)(totalTime * 12), p.x, p.y, 2);
        g.setClip(originalClip);
        assets.stretch(g, "spr_m_hud", 0, 93, 33, 855, 555);
        drawHud(g);
        if (session.isChoosing()) {
            int index = 0;
            for (Story.Choice choice : session.choices()) {
                int y = 65 + index * 112;
                Rectangle rect = new Rectangle(480, y, 270, 96);
                assets.draw(g, "spr_opcion", rect.contains(mouseX, mouseY) ? 1 : 0, 480, y, 3);
                centered(g, "" + (index + 1), 495, y + 22, 18, Color.WHITE);
                wrapped(g, choice.text, 505, y + 48, 224, 22, 17, INK, true);
                buttons.add(new Button(rect, () -> choose(choice.id))); index++;
            }
        }
        assets.draw(g, "spr_text_box", 0, 150, 465, 3);
        int chibi = "intenta".equals(session.node()) ? 2 : "divertido".equals(session.node()) ? 3 : 0;
        assets.draw(g, "spr_giffany_chibi", chibi, 150, 465, 3);
        wrapped(g, session.visibleText(), 280, 491, 405, 25, 18, INK, false);
        if (!session.isTyping() && !session.isChoosing()) assets.draw(g, "spr_space", (int)(totalTime * 6), 741, 538, .65);
        centered(g, word("controls"), 502, 597, 12, INK);
        if (session.gameOver()) {
            g.setColor(new Color(30, 8, 40, 185)); g.fillRect(0, 0, WIDTH, HEIGHT);
            card(g, 235, 180, 535, 240); centered(g, word("gameOver"), 502, 248, 30, INK);
            button(g, 342, 290, 320, 50, word("new"), () -> newGame());
            button(g, 342, 350, 320, 44, word("menu"), () -> setScreen(Screen.MENU));
        }
    }

    private void drawCharacter(Graphics2D g) {
        String node = session.node(); int line = session.lineIndex();
        boolean alternate = "clase".equals(node) && line < 2 || "Op_1_clase".equals(node) && line >= 2 || "Op_2_clase".equals(node) && line < 2;
        if (alternate) {
            boolean excited = "clase".equals(node) && line == 0 || "Op_1_clase".equals(node) && line == 2 || "Op_2_clase".equals(node) && line == 0;
            assets.draw(g, excited ? "spr_excited" : "spr_talk_front", session.isTyping() ? (int)(totalTime * 8) : 0, 255, 496, 2.5);
        } else if ("divertido".equals(node) && line == 0) {
            assets.draw(g, "spr_laught", (int)(totalTime * 8), 226, 495, 2.5);
        } else {
            assets.draw(g, "spr_giffany_1", "inicio".equals(node) ? 0 : 1, 226, 495, 2.5);
            int blink = totalTime % 5 < .18 ? 3 : 0;
            assets.draw(g, "spr_giffany_eyes_1", blink, 261, 197.5, 2.5);
            assets.draw(g, "spr_gf_mouth_1", session.isTyping() ? (int)(totalTime * 10) % 9 : 0, 291, 240, 2.5);
        }
    }

    private void drawHud(Graphics2D g) {
        centered(g, word("points"), 858, 80, 15, INK);
        centered(g, "" + Math.round(shownPoints), 858, 127, 27, Color.WHITE);
        String[] labels = {"charisma", "health", "lives", "damage", "power"};
        String[] values = {"" + state.charisma, String.format(Locale.ROOT, "%.1f%%", shownHealth), "" + state.lives,
                String.format(Locale.ROOT, "%.0f%%", state.damage), "" + state.powerUps};
        int[] positions = {180, 245, 309, 374, 437};
        for (int i = 0; i < labels.length; i++) {
            centered(g, word(labels[i]), 858, positions[i], 14, INK);
            centered(g, values[i], 858, positions[i] + 20, 19, i == 1 && state.health < 25 ? new Color(180, 16, 50) : Color.WHITE);
        }
        centered(g, word("day") + " " + state.day, 858, 526, 17, INK);
        centered(g, String.format(Locale.ROOT, "%02d:%02d", state.hour, state.minutes), 858, 558, 22, Color.WHITE);
    }

    private void drawSecret(Graphics2D g) {
        pattern(g);
        if (elapsed < 5) {
            assets.draw(g, "spr_giffany_walk", (int)(elapsed * 12), 1100 - elapsed * 250, 315, 2.5);
        } else if (elapsed < 7.2) {
            assets.draw(g, "spr_no_soy", (int)((elapsed - 5) * 12), 502, 310, 2.7);
        } else if (elapsed < 12) {
            assets.draw(g, "spr_special_action", Math.min(38, (int)((elapsed - 7.2) * 12)), 502, 310, 2.7);
        } else {
            double scale = elapsed > 24 ? Math.max(.1, 1.7 - (elapsed - 24) * .5) : 1.7;
            assets.draw(g, "ezgif_1_fab5adde94ca", Math.min(216, (int)((elapsed - 12) * 15)), 502, 300, scale);
        }
    }

    private void drawLetter(Graphics2D g) {
        pattern(g); card(g, 50, 75, 905, 445);
        centered(g, word("letter"), 502, 120, 28, INK);
        g.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 11)); g.setColor(INK);
        int y = 152;
        for (String line : letter.split("\\R")) { g.drawString(line, 148, y); y += 14; }
        button(g, 240, 535, 250, 48, word("menu"), () -> setScreen(Screen.MENU));
        button(g, 515, 535, 250, 48, word("exit"), () -> quit.run());
    }

    private void card(Graphics2D g, int x, int y, int w, int h) {
        g.setColor(new Color(85, 24, 98, 150)); g.fillRoundRect(x + 5, y + 7, w, h, 22, 22);
        g.setPaint(new GradientPaint(x, y, new Color(0xfffafa), x, y+h, new Color(0xf4e3ff)));
        g.fillRoundRect(x, y, w, h, 22, 22);
        g.setColor(new Color(255, 255, 255, 212));
        g.drawRoundRect(x+3, y+3, w-6, h-6, 19, 19);
        g.setStroke(new BasicStroke(3)); g.setColor(PINK); g.drawRoundRect(x, y, w, h, 22, 22);
    }

    private void button(Graphics2D g, int x, int y, int w, int h, String label, Runnable action) {
        Rectangle rect = new Rectangle(x, y, w, h); boolean hover = rect.contains(mouseX, mouseY);
        g.setColor(INK); g.fillRoundRect(x + 3, y + 4, w, h, 12, 12);
        g.setPaint(new GradientPaint(x, y, hover ? new Color(0xffdef7) : new Color(0xbcfff9),
                                     x, y+h, hover ? new Color(0xff95d9) : new Color(0x51c9df)));
        g.fillRoundRect(x, y, w, h, 12, 12);
        g.setColor(Color.WHITE); g.setStroke(new BasicStroke(2)); g.drawRoundRect(x + 3, y + 3, w - 6, h - 6, 10, 10);
        centered(g, label, x + w / 2, y + h / 2 + 7, 20, INK);
        buttons.add(new Button(rect, action));
    }

    private void smallButton(Graphics2D g, int x, int y, int w, String label, Runnable action) {
        Rectangle rect = new Rectangle(x, y, w, 30);
        g.setColor(rect.contains(mouseX, mouseY) ? new Color(255, 224, 247, 250) : new Color(255, 240, 253, 225));
        g.fillRoundRect(x, y, w, 30, 10, 10);
        centered(g, label, x + w / 2, y + 21, 14, INK); buttons.add(new Button(rect, action));
    }

    private void centered(Graphics2D g, String text, int x, int baseline, int size, Color color) {
        g.setFont(new Font(Font.SANS_SERIF, Font.BOLD, size)); g.setColor(color);
        g.drawString(text, x - g.getFontMetrics().stringWidth(text) / 2, baseline);
    }

    private void wrapped(Graphics2D g, String text, int x, int y, int width, int lineHeight, int size, Color color, boolean center) {
        g.setFont(new Font(Font.SANS_SERIF, Font.BOLD, size)); g.setColor(color);
        FontMetrics metrics = g.getFontMetrics(); StringBuilder line = new StringBuilder();
        for (String word : text.split(" ")) {
            if (line.length() > 0 && metrics.stringWidth(line + " " + word) > width) {
                g.drawString(line.toString(), center ? x + (width - metrics.stringWidth(line.toString())) / 2 : x, y);
                y += lineHeight; line.setLength(0);
            }
            if (line.length() > 0) line.append(' '); line.append(word);
        }
        g.drawString(line.toString(), center ? x + (width - metrics.stringWidth(line.toString())) / 2 : x, y);
    }

    private void logicalMouse(MouseEvent e) {
        double scale = Math.min(getWidth() / (double)WIDTH, getHeight() / (double)HEIGHT);
        mouseX = (int)((e.getX() - (getWidth() - WIDTH * scale) / 2) / scale);
        mouseY = (int)((e.getY() - (getHeight() - HEIGHT * scale) / 2) / scale);
    }

    @Override public void mousePressed(MouseEvent e) {
        if (e.getButton() != MouseEvent.BUTTON1) return;
        requestFocusInWindow(); logicalMouse(e);
        List<Button> targets = new ArrayList<Button>(buttons);
        Collections.reverse(targets);
        for (Button b : targets) if (b.bounds.contains(mouseX, mouseY)) { audio.effect("snd_select"); b.action.run(); repaint(); return; }
        if (screen == Screen.INTRO) setScreen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
        else if (screen == Screen.GAME && !session.gameOver()) {
            if (new Rectangle(110, 60, 295, 375).contains(mouseX, mouseY)) {
                if (++portraitClicks >= 3) { portraitClicks = 0; session.laugh(); }
            } else if (mouseX >= 150 && mouseX <= 770 && mouseY >= 450) session.advance();
        }
    }

    @Override public void keyPressed(KeyEvent e) {
        int key = e.getKeyCode();
        if (screen == Screen.NAME) {
            if (key == KeyEvent.VK_ENTER) confirmName();
            else if (key == KeyEvent.VK_BACK_SPACE && !enteredName.isEmpty()) enteredName = enteredName.substring(0, enteredName.offsetByCodePoints(enteredName.length(), -1));
            else if (key == KeyEvent.VK_V && e.isControlDown()) {
                try { enteredName = String.valueOf(Toolkit.getDefaultToolkit().getSystemClipboard().getData(DataFlavor.stringFlavor)).replaceAll("[\\p{Cntrl}]", ""); limitName(); }
                catch (Exception ex) { audio.effect("snd_error"); }
            } else if (key == KeyEvent.VK_ESCAPE) setScreen(Screen.LANGUAGE);
            repaint(); return;
        }
        if (key == KeyEvent.VK_M) { toggleSound(); return; }
        if (key == KeyEvent.VK_ESCAPE) { save(); setScreen(Screen.MENU); return; }
        if (screen == Screen.INTRO && (key == KeyEvent.VK_SPACE || key == KeyEvent.VK_ENTER)) setScreen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
        else if (screen == Screen.HISTORY && (key == KeyEvent.VK_SPACE || key == KeyEvent.VK_ENTER)) beginGame();
        else if (screen == Screen.GAME) {
            if (key == KeyEvent.VK_SPACE || key == KeyEvent.VK_ENTER) session.advance();
            int choice = key >= KeyEvent.VK_1 && key <= KeyEvent.VK_3 ? key - KeyEvent.VK_1 : key >= KeyEvent.VK_NUMPAD1 && key <= KeyEvent.VK_NUMPAD3 ? key - KeyEvent.VK_NUMPAD1 : -1;
            if (choice >= 0 && session.isChoosing() && choice < session.choices().size()) choose(session.choices().get(choice).id);
        }
        repaint();
    }

    private void limitName() {
        if (enteredName.codePointCount(0, enteredName.length()) > 6) enteredName = enteredName.substring(0, enteredName.offsetByCodePoints(0, 6));
    }
    @Override public void keyTyped(KeyEvent e) {
        if (screen == Screen.NAME && !e.isControlDown() && !Character.isISOControl(e.getKeyChar())) { enteredName += e.getKeyChar(); limitName(); repaint(); }
    }
    @Override public void mouseMoved(MouseEvent e) { logicalMouse(e); repaint(); }
    @Override public void mouseDragged(MouseEvent e) { mouseMoved(e); }
    @Override public void mouseExited(MouseEvent e) { mouseX = mouseY = -1; repaint(); }
    @Override public void mouseEntered(MouseEvent e) { mouseMoved(e); }
    @Override public void mouseReleased(MouseEvent e) { }
    @Override public void mouseClicked(MouseEvent e) { }
    @Override public void keyReleased(KeyEvent e) { }

    /** Deterministic render fixtures used by the headless smoke test. */
    void preview(String name) {
        state.language = "RU"; state.name = "АНДРЕЙ";
        screen = Screen.valueOf(name.toUpperCase(Locale.ROOT)); elapsed = 2;
        if (screen == Screen.GAME) {
            state.quest = "inicio"; session = new GameSession(state, story, new Random(7));
            for (int i = 0; i < 8; i++) session.advance();
            shownHealth = state.health;
        }
        if (screen == Screen.NAME) enteredName = state.name;
        if (screen == Screen.LETTER) elapsed = 1;
    }
}
