package academy;

import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import javax.sound.sampled.*;

/** Audio loading stays off the Swing event thread. No native game DLLs. */
public final class Audio implements AutoCloseable {
    private final Assets assets;
    private final boolean disabled;
    private final ExecutorService executor = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "academy-audio"); t.setDaemon(true); return t;
    });
    private final List<Clip> effects = new ArrayList<Clip>();
    private Clip music;
    private volatile boolean muted, closed;
    private volatile String requestedMusic = "";
    private boolean warned;

    public Audio(Assets assets, boolean disabled) { this.assets = assets; this.disabled = disabled; }
    public void mute(boolean value) { muted = value; music(requestedMusic, true); }
    public void music(String name) { music(name, false); }
    private void music(String name, boolean force) {
        if (closed || disabled) return;
        if (!force && Objects.equals(requestedMusic, name)) return;
        requestedMusic = name;
        executor.execute(() -> {
            if (music != null) { music.close(); music = null; }
            if (muted || name.isEmpty() || !name.equals(requestedMusic) || closed) return;
            Clip next = open(name);
            if (next == null) return;
            if (muted || closed || !name.equals(requestedMusic)) { next.close(); return; }
            music = next; gain(music, -12); music.loop(Clip.LOOP_CONTINUOUSLY);
        });
    }

    public void effect(String name) {
        if (closed || muted || disabled) return;
        executor.execute(() -> {
            if (closed || muted) return;
            Iterator<Clip> iter = effects.iterator();
            while (iter.hasNext()) { Clip clip = iter.next(); if (!clip.isRunning()) { clip.close(); iter.remove(); } }
            if (effects.size() >= 6) effects.remove(0).close();
            Clip clip = open(name);
            if (clip != null) { gain(clip, -5); effects.add(clip); clip.start(); }
        });
    }

    private Clip open(String name) {
        Clip clip = null;
        try (InputStream raw = new BufferedInputStream(Assets.stream(assets.audioPath(name)));
             AudioInputStream in = AudioSystem.getAudioInputStream(raw)) {
            clip = AudioSystem.getClip(); clip.open(in); return clip;
        } catch (IOException | UnsupportedAudioFileException | LineUnavailableException | IllegalArgumentException ex) {
            if (clip != null) clip.close();
            if (!warned) { System.err.println("Audio unavailable: " + ex.getMessage()); warned = true; }
            return null;
        }
    }

    private void gain(Clip clip, float db) {
        if (clip.isControlSupported(FloatControl.Type.MASTER_GAIN)) {
            FloatControl c = (FloatControl)clip.getControl(FloatControl.Type.MASTER_GAIN);
            c.setValue(Math.max(c.getMinimum(), Math.min(c.getMaximum(), db)));
        }
    }

    @Override public void close() {
        if (closed) return;
        closed = true;
        executor.execute(() -> { if (music != null) music.close(); for (Clip c : effects) c.close(); effects.clear(); });
        executor.shutdown();
    }
}
