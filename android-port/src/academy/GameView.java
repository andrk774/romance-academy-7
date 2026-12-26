package academy;

import android.app.*;
import android.content.*;
import android.graphics.*;
import android.os.SystemClock;
import android.text.InputFilter;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.List;

/** Android Canvas implementation: landscape game coordinates with touch hit testing. */
public final class GameView extends View {
    private static final int W = 1005, H = 600, INK = 0xff48195b, PINK = 0xffff5ed3;
    private enum Screen { INTRO, LANGUAGE, MENU, HISTORY, GAME, SECRET, LETTER }
    private final Activity activity;
    private final Assets assets;
    private final Story story;
    private final AndroidSave saves;
    private final AndroidAudio audio;
    private final GameState state;
    private final Random random = new Random();
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final List<Button> buttons = new ArrayList<Button>();
    private final List<Particle> particles = new ArrayList<Particle>();
    private GameSession session;
    private Screen screen = Screen.INTRO;
    private boolean running, changingLanguage, specialShown;
    private double elapsed, time, shownPoints, shownHealth;
    private float scale = 1, originX, originY, downX, downY;
    private long lastFrame, savedRevision;
    private int portraitClicks;
    private String letter;

    private static final class Button {
        final RectF bounds; final Runnable action;
        Button(RectF bounds, Runnable action) { this.bounds = bounds; this.action = action; }
    }
    private static final class Particle {
        float x, y, speed; final String sprite;
        Particle(float x, float y, float speed, String sprite) { this.x = x; this.y = y; this.speed = speed; this.sprite = sprite; }
    }

    private final Runnable frame = new Runnable() {
        @Override public void run() {
            if (!running) return;
            long now = SystemClock.uptimeMillis();
            double dt = Math.min(.1, Math.max(0, (now - lastFrame) / 1000.0)); lastFrame = now;
            update(dt); invalidate(); postOnAnimation(this);
        }
    };

    public GameView(Activity activity) {
        super(activity); this.activity = activity;
        assets = new Assets(activity); story = new Story(); saves = new AndroidSave(activity);
        state = saves.load(); audio = new AndroidAudio(activity, assets); audio.muted(state.muted);
        setFocusable(true); setClickable(true); setContentDescription("Romance Academy 7");
        StringBuilder text = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(Assets.open("misc/love u.txt"), StandardCharsets.UTF_8))) {
            String line; while ((line = reader.readLine()) != null) text.append(line).append('\n');
        } catch (IOException e) { text.append("GIFfany ~ \u2665"); }
        letter = text.toString();
    }

    public void resume() {
        if (running) return;
        running = true; lastFrame = SystemClock.uptimeMillis(); audio.resume(); postOnAnimation(frame);
    }
    public void pause() { running = false; removeCallbacks(frame); saves.save(state); audio.pause(); }
    public void close() { pause(); audio.close(); assets.trim(); }
    public void trim() { assets.trim(); }
    public void back() {
        if (screen != Screen.MENU && screen != Screen.LANGUAGE) { save(); screen(Screen.MENU); }
        else new AlertDialog.Builder(activity).setMessage(word("exit") + "?")
            .setPositiveButton(word("exit"), (d, w) -> activity.finish()).setNegativeButton(android.R.string.cancel, null).show();
    }
    private void save() { saves.save(state); if (session != null) savedRevision = session.revision; }
    private String word(String key) { return Words.get(state.language, key); }

    private void screen(Screen next) {
        screen = next; elapsed = 0; buttons.clear(); particles.clear();
        switch (next) {
            case MENU: audio.music("mus_menu"); break;
            case LANGUAGE: audio.music("mus_menu_len"); break;
            case HISTORY: audio.music("mus_history"); break;
            case GAME: audio.music("mus_game"); break;
            case SECRET: specialShown = false; audio.music("snd_fondo_frame"); break;
            default: audio.music(""); break;
        }
        invalidate();
    }

    private void update(double dt) {
        elapsed += dt; time += dt;
        if (screen == Screen.INTRO && elapsed >= 3) screen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
        if (screen == Screen.HISTORY && elapsed >= 10) begin();
        if (screen == Screen.GAME) {
            session.tick(dt);
            shownPoints = approach(shownPoints, state.lovePoints, dt * 90);
            shownHealth = approach(shownHealth, state.health, dt * 50);
            if (savedRevision != session.revision) save();
        }
        if (screen == Screen.SECRET) {
            if (elapsed >= 5 && elapsed - dt < 5) audio.effect("ES".equals(state.language) ? "snd_no_soy" : "snd_no_soy_en");
            if (elapsed >= 7.2 && elapsed - dt < 7.2) audio.effect("ES".equals(state.language) ? "snd_special" : "snd_special_en");
            if (elapsed >= 10 && !specialShown) { specialShown = true; audio.effect("snd_ladridos"); showExtras(); }
            if (elapsed >= 12 && elapsed - dt < 12) audio.effect("ES".equals(state.language) ? "snd_programers" : "snd_programers_en");
            if (elapsed >= 27) screen(Screen.MENU);
        }
        Iterator<Particle> iterator = particles.iterator();
        while (iterator.hasNext()) { Particle p = iterator.next(); p.y += p.speed * dt; if (p.y > 800) iterator.remove(); }
    }
    private static double approach(double current, double target, double step) {
        return current < target ? Math.min(target, current + step) : Math.max(target, current - step);
    }
    private void begin() {
        session = new GameSession(state, story, random); shownHealth = state.health; shownPoints = state.lovePoints;
        portraitClicks = 0; save(); screen(Screen.GAME);
    }
    private void select(int id) {
        GameSession.Result result = session.choose(id);
        if (result == GameSession.Result.NONE) return;
        if (result == GameSession.Result.WRONG) audio.effect("snd_fail");
        if (result == GameSession.Result.CORRECT) {
            audio.effect("snd_correct"); particles.add(new Particle(350, -100, 330, "spr_cato"));
            for (int i = 0; i < 15; i++) particles.add(new Particle(120 + random.nextInt(600), -100 - random.nextInt(250), 260 + random.nextInt(150), "spr_moneda"));
        }
        if (result == GameSession.Result.EXIT) screen(Screen.LETTER);
        if (result == GameSession.Result.RESTART) screen(Screen.HISTORY);
        save();
    }
    private void newGame() {
        new AlertDialog.Builder(activity).setMessage(word("restartConfirm"))
            .setPositiveButton(word("new"), (d, w) -> { state.restart(); save(); screen(Screen.HISTORY); })
            .setNegativeButton(android.R.string.cancel, null).show();
    }
    private void language(String language) {
        state.language = language;
        if (changingLanguage && !state.name.isEmpty()) { changingLanguage = false; save(); screen(Screen.MENU); }
        else showName();
    }
    private void showName() {
        EditText input = new EditText(activity); input.setSingleLine(true); input.setText(state.name);
        input.setFilters(new InputFilter[] { new InputFilter.LengthFilter(6) }); input.setTextSize(22);
        input.setSelectAllOnFocus(true);
        FrameLayout holder = new FrameLayout(activity); int gap = (int)(24 * getResources().getDisplayMetrics().density);
        holder.setPadding(gap, gap / 2, gap, 0); holder.addView(input);
        AlertDialog dialog = new AlertDialog.Builder(activity).setTitle(word("name")).setView(holder)
            .setPositiveButton(word("confirm"), null).setNegativeButton(word("back"), null).create();
        dialog.setOnShowListener(d -> {
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (input.getText().toString().trim().isEmpty()) { input.setError(word("name")); return; }
                state.name = input.getText().toString().trim().toUpperCase(Locale.ROOT); state.normalize();
                save(); dialog.dismiss(); screen(Screen.MENU);
            });
            input.requestFocus(); dialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE);
        });
        dialog.show();
    }
    private void showExtras() {
        new AlertDialog.Builder(activity).setTitle("GIFfany").setMessage("ES".equals(state.language) ? "Hola~ ^^ <3" : "Hi~ ^^ <3")
            .setPositiveButton("\u2665", (d, w) -> showLetterDialog())
            .setNeutralButton("GIF", (d, w) -> showGif()).setNegativeButton(word("confirm"), null).show();
    }
    private void showLetterDialog() {
        TextView text = new TextView(activity); text.setText(letter); text.setTypeface(Typeface.MONOSPACE); text.setTextSize(8);
        HorizontalScrollView horizontal = new HorizontalScrollView(activity); horizontal.addView(text);
        ScrollView vertical = new ScrollView(activity); vertical.addView(horizontal);
        new AlertDialog.Builder(activity).setTitle(word("letter")).setView(vertical).setPositiveButton(word("confirm"), null).show();
    }
    private void showGif() {
        GifView gif = new GifView(activity);
        new AlertDialog.Builder(activity).setTitle("GIFfany").setView(gif).setPositiveButton(word("confirm"), null).show();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas); canvas.drawColor(0xff301634);
        scale = Math.min(getWidth() / (float)W, getHeight() / (float)H);
        originX = (getWidth() - W * scale) / 2; originY = (getHeight() - H * scale) / 2;
        canvas.save(); canvas.translate(originX, originY); canvas.scale(scale, scale); canvas.clipRect(0, 0, W, H);
        buttons.clear();
        switch (screen) {
            case INTRO: intro(canvas); break;
            case LANGUAGE: languages(canvas); break;
            case MENU: menu(canvas); break;
            case HISTORY: history(canvas); break;
            case GAME: game(canvas); break;
            case SECRET: secret(canvas); break;
            case LETTER: letter(canvas); break;
        }
        if (screen != Screen.INTRO) {
            smallButton(canvas, 12, 4, 170, state.muted ? word("soundOff") : word("soundOn"), () -> { state.muted = !state.muted; audio.muted(state.muted); save(); });
            if (screen != Screen.MENU && screen != Screen.LANGUAGE)
                smallButton(canvas, 833, 4, 160, word("menu"), () -> { save(); screen(Screen.MENU); });
        }
        canvas.restore();
    }
    private void pattern(Canvas c) {
        int offset = -(int)((time * 15) % 138);
        for (int x = offset; x < W; x += 138) for (int y = offset; y < H; y += 138) assets.stretch(c, "spr_background", 0, x, y, 138, 138);
    }
    private void intro(Canvas c) {
        c.drawColor(Color.WHITE); assets.draw(c, "spr_2000", (int)(elapsed * 30), 502, 280, 2);
        centered(c, "Romance Academy 7", 502, 500, 28, INK); centered(c, "Android Edition", 502, 538, 20, INK);
    }
    private void menu(Canvas c) {
        assets.stretch(c, "spr_menu", (int)(time * 8), 0, 0, W, H);
        fill(c, 318, 318, 370, 245, 0xddeffaff, 20);
        button(c, 348, 333, 310, 48, word("start") + (state.name.isEmpty() ? "" : " · " + state.name), () -> {
            if (state.name.isEmpty()) screen(Screen.LANGUAGE); else screen(Screen.HISTORY);
        });
        button(c, 348, 389, 310, 48, word("new"), () -> newGame());
        button(c, 348, 445, 310, 48, word("secret"), () -> {
            if (random.nextInt(11) == 7) screen(Screen.SECRET);
            else { audio.effect("snd_error"); Toast.makeText(activity, word("notLucky"), Toast.LENGTH_SHORT).show(); }
        });
        button(c, 348, 501, 310, 48, word("exit"), () -> activity.finish());
        smallButton(c, 12, 550, 170, word("language"), () -> { changingLanguage = true; screen(Screen.LANGUAGE); });
    }
    private void languages(Canvas c) {
        pattern(c); card(c, 35, 100, 935, 405); centered(c, "Выберите язык / Choose a language", 502, 165, 30, INK);
        String[] codes = {"ES", "EN", "RU", "PT"}, labels = {"Español", "English", "Русский", "Português"};
        for (int i = 0; i < codes.length; i++) {
            int x = 142 + 240 * i; final String code = codes[i]; assets.draw(c, "spr_flags", i, x, 285, 1.7f);
            button(c, x - 103, 365, 206, 58, labels[i], () -> language(code));
        }
        if (!state.name.isEmpty()) button(c, 402, 442, 200, 48, word("back"), () -> screen(Screen.MENU));
    }
    private void history(Canvas c) {
        assets.stretch(c, "spr_hi_bg", (int)(elapsed * 15), 0, 0, W, H); card(c, 120, 215, 765, 160);
        String first, second;
        if (state.language.equals("RU")) { first = "Когда цветут вишневые лепестки Академии Романтики…"; second = "Всё может случиться."; }
        else if (state.language.equals("ES")) { first = "Cuando los pétalos de los cerezos de la academia del romance florecen…"; second = "Todo puede pasar."; }
        else if (state.language.equals("PT")) { first = "Quando as pétalas da Academia de Romance florescem…"; second = "Tudo pode acontecer."; }
        else { first = "When the cherry petals of Romance Academy bloom…"; second = "Anything can happen."; }
        wrapped(c, elapsed < 5 ? first : second, 160, 267, 685, 34, 28, INK, true);
        button(c, 352, 490, 300, 58, word("confirm"), () -> begin());
    }
    private void game(Canvas c) {
        pattern(c); assets.stretch(c, "spr_game_bg", 0, 108, 48, 648, 450);
        c.save(); c.clipRect(108, 48, 756, 498); character(c);
        for (Particle p : particles) assets.draw(c, p.sprite, (int)(time * 12), p.x, p.y, 2);
        c.restore(); assets.stretch(c, "spr_m_hud", 0, 93, 33, 855, 555); hud(c);
        if (session.isChoosing()) {
            int i = 0;
            for (Story.Choice choice : session.choices()) {
                int y = 65 + i * 112; assets.draw(c, "spr_opcion", 0, 480, y, 3);
                centered(c, "" + (i + 1), 495, y + 22, 18, Color.WHITE);
                wrapped(c, choice.text, 505, y + 48, 224, 22, 17, INK, true);
                buttons.add(new Button(new RectF(480, y, 750, y + 96), () -> select(choice.id))); i++;
            }
        }
        assets.draw(c, "spr_text_box", 0, 150, 465, 3);
        int mood = session.node().equals("intenta") ? 2 : session.node().equals("divertido") ? 3 : 0;
        assets.draw(c, "spr_giffany_chibi", mood, 150, 465, 3);
        wrapped(c, session.visibleText(), 280, 493, 405, 25, 18, INK, false);
        if (!session.isTyping() && !session.isChoosing()) assets.draw(c, "spr_tap", (int)(time * 6), 741, 538, .65f);
        if (session.gameOver()) {
            fill(c, 0, 0, W, H, 0xbb200828, 0); card(c, 235, 180, 535, 240);
            centered(c, word("gameOver"), 502, 248, 30, INK);
            button(c, 342, 285, 320, 54, word("new"), () -> newGame());
            button(c, 342, 351, 320, 48, word("menu"), () -> screen(Screen.MENU));
        }
    }
    private void character(Canvas c) {
        String node = session.node(); int line = session.lineIndex();
        boolean alternate = node.equals("clase") && line < 2 || node.equals("Op_1_clase") && line >= 2 || node.equals("Op_2_clase") && line < 2;
        if (alternate) {
            boolean excited = node.equals("clase") && line == 0 || node.equals("Op_1_clase") && line == 2 || node.equals("Op_2_clase") && line == 0;
            assets.draw(c, excited ? "spr_excited" : "spr_talk_front", session.isTyping() ? (int)(time * 8) : 0, 255, 496, 2.5f);
        } else if (node.equals("divertido") && line == 0) assets.draw(c, "spr_laught", (int)(time * 8), 226, 495, 2.5f);
        else {
            assets.draw(c, "spr_giffany_1", node.equals("inicio") ? 0 : 1, 226, 495, 2.5f);
            assets.draw(c, "spr_giffany_eyes_1", time % 5 < .18 ? 3 : 0, 261, 197.5f, 2.5f);
            assets.draw(c, "spr_gf_mouth_1", session.isTyping() ? (int)(time * 10) % 9 : 0, 291, 240, 2.5f);
        }
    }
    private void hud(Canvas c) {
        centered(c, word("points"), 858, 80, 15, INK); centered(c, "" + Math.round(shownPoints), 858, 127, 27, Color.WHITE);
        String[] labels = {"charisma", "health", "lives", "damage", "power"};
        String[] values = {"" + state.charisma, String.format(Locale.ROOT, "%.1f%%", shownHealth), "" + state.lives,
            String.format(Locale.ROOT, "%.0f%%", state.damage), "" + state.powerUps};
        int[] y = {180, 245, 309, 374, 437};
        for (int i = 0; i < y.length; i++) {
            centered(c, word(labels[i]), 858, y[i], 14, INK);
            centered(c, values[i], 858, y[i] + 20, 19, i == 1 && state.health < 25 ? 0xffb41032 : Color.WHITE);
        }
        centered(c, word("day") + " " + state.day, 858, 526, 17, INK);
        centered(c, String.format(Locale.ROOT, "%02d:%02d", state.hour, state.minutes), 858, 558, 22, Color.WHITE);
    }
    private void secret(Canvas c) {
        pattern(c);
        if (elapsed < 5) assets.draw(c, "spr_giffany_walk", (int)(elapsed * 12), (float)(1100 - elapsed * 250), 315, 2.5f);
        else if (elapsed < 7.2) assets.draw(c, "spr_no_soy", (int)((elapsed - 5) * 12), 502, 310, 2.7f);
        else if (elapsed < 12) assets.draw(c, "spr_special_action", Math.min(38, (int)((elapsed - 7.2) * 12)), 502, 310, 2.7f);
        else assets.draw(c, "ezgif_1_fab5adde94ca", Math.min(216, (int)((elapsed - 12) * 15)), 502, 300,
            elapsed > 24 ? (float)Math.max(.1, 1.7 - (elapsed - 24) * .5) : 1.7f);
    }
    private void letter(Canvas c) {
        pattern(c); card(c, 50, 75, 905, 445); centered(c, word("letter"), 502, 120, 28, INK);
        paint.setTypeface(Typeface.MONOSPACE); paint.setTextSize(11); paint.setColor(INK); paint.setTextAlign(Paint.Align.LEFT);
        int y = 152; for (String line : letter.split("\n")) { c.drawText(line, 148, y, paint); y += 14; }
        button(c, 240, 535, 250, 54, word("menu"), () -> screen(Screen.MENU));
        button(c, 515, 535, 250, 54, word("exit"), () -> activity.finish());
    }
    private void fill(Canvas c, float x, float y, float width, float height, int color, float radius) {
        paint.setColor(color); paint.setStyle(Paint.Style.FILL); c.drawRoundRect(x, y, x + width, y + height, radius, radius, paint);
    }
    // Reuse gradients across draws, including when several buttons share a size.
    private final LinearGradient paper = new LinearGradient(0,0,0,1,0xfffffafa,0xfff4e3ff,Shader.TileMode.CLAMP);
    private final LinearGradient aqua = new LinearGradient(0,0,0,1,0xffbcfff9,0xff51c9df,Shader.TileMode.CLAMP);
    private final Matrix shades = new Matrix();
    private void enamel(Canvas c, int x, int y, int w, int h, LinearGradient color, int radius) {
        shades.setScale(1, h);
        shades.postTranslate(x, y);
        color.setLocalMatrix(shades);
        paint.setShader(color);
        fill(c, x, y, w, h, Color.WHITE, radius);
        paint.setShader(null);
    }
    private void card(Canvas c, int x, int y, int width, int height) {
        fill(c, x + 5, y + 7, width, height, 0x99551862, 22); fill(c, x, y, width, height, PINK, 22);
        enamel(c, x + 3, y + 3, width - 6, height - 6, paper, 19);
    }
    private void button(Canvas c, int x, int y, int width, int height, String text, Runnable action) {
        fill(c, x + 3, y + 4, width, height, INK, 12); fill(c, x, y, width, height, Color.WHITE, 12);
        enamel(c, x + 3, y + 3, width - 6, height - 6, aqua, 10);
        centered(c, text, x + width / 2, y + height / 2 + 7, 20, INK);
        buttons.add(new Button(new RectF(x, y, x + width, y + height), action));
    }
    private void smallButton(Canvas c, int x, int y, int width, String text, Runnable action) {
        fill(c, x, y, width, 42, 0xeefff0fd, 10); centered(c, text, x + width / 2, y + 28, 18, INK);
        buttons.add(new Button(new RectF(x, y, x + width, y + 42), action));
    }
    private void centered(Canvas c, String text, float x, float y, float size, int color) {
        paint.setTypeface(Typeface.create("sans-serif", Typeface.BOLD)); paint.setTextAlign(Paint.Align.CENTER);
        paint.setColor(color); paint.setTextSize(size); c.drawText(text, x, y, paint);
    }
    private void wrapped(Canvas c, String text, int x, int y, int width, int lineHeight, int size, int color, boolean center) {
        paint.setTypeface(Typeface.create("sans-serif", Typeface.BOLD)); paint.setTextSize(size); paint.setColor(color);
        paint.setTextAlign(center ? Paint.Align.CENTER : Paint.Align.LEFT); StringBuilder line = new StringBuilder();
        for (String word : text.split(" ")) {
            if (line.length() > 0 && paint.measureText(line + " " + word) > width) {
                c.drawText(line.toString(), center ? x + width / 2 : x, y, paint); y += lineHeight; line.setLength(0);
            }
            if (line.length() > 0) line.append(' '); line.append(word);
        }
        c.drawText(line.toString(), center ? x + width / 2 : x, y, paint);
    }
    @Override public boolean onTouchEvent(android.view.MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) { downX = event.getX(); downY = event.getY(); return true; }
        if (event.getActionMasked() == MotionEvent.ACTION_UP) {
            if (Math.hypot(event.getX() - downX, event.getY() - downY) > 32 * getResources().getDisplayMetrics().density) return true;
            performClick(); float x = (event.getX() - originX) / scale, y = (event.getY() - originY) / scale;
            List<Button> targets = new ArrayList<Button>(buttons); Collections.reverse(targets);
            for (Button b : targets) if (b.bounds.contains(x, y)) { audio.effect("snd_select"); b.action.run(); invalidate(); return true; }
            if (screen == Screen.INTRO) screen(state.name.isEmpty() ? Screen.LANGUAGE : Screen.MENU);
            else if (screen == Screen.GAME && !session.gameOver()) {
                if (x >= 110 && x <= 405 && y >= 60 && y <= 435) { if (++portraitClicks >= 3) { portraitClicks = 0; session.laugh(); } }
                else if (x >= 150 && x <= 780 && y >= 450 && y <= 590) session.advance();
            }
            invalidate(); return true;
        }
        return true;
    }
    @Override public boolean performClick() { super.performClick(); return true; }

    private static final class GifView extends View {
        private Movie movie; private long started = SystemClock.uptimeMillis();
        GifView(Context context) {
            super(context); setLayerType(View.LAYER_TYPE_SOFTWARE, null);
            try (InputStream in = Assets.open("misc/eye.gif")) { movie = Movie.decodeStream(in); }
            catch (IOException ignored) { }
            setMinimumHeight((int)(200 * getResources().getDisplayMetrics().density));
        }
        @Override protected void onDraw(Canvas c) {
            if (movie == null) return;
            float scale = Math.min(getWidth() / (float)movie.width(), getHeight() / (float)movie.height());
            c.save(); c.translate((getWidth() - movie.width() * scale) / 2, (getHeight() - movie.height() * scale) / 2); c.scale(scale, scale);
            movie.setTime((int)((SystemClock.uptimeMillis() - started) % Math.max(1, movie.duration()))); movie.draw(c, 0, 0); c.restore();
            if (isShown()) postInvalidateOnAnimation();
        }
    }
}
