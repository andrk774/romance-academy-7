package academy;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.*;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.io.IOException;
import java.util.*;

/** MediaPlayer streams packaged, uncompressed WAV files without large decoded clips. */
public final class AndroidAudio {
    private final Context context;
    private final Assets assets;
    private final List<MediaPlayer> effects = new ArrayList<MediaPlayer>();
    private final AudioManager manager;
    private final AudioFocusRequest focusRequest;
    private MediaPlayer music;
    private String track = "";
    private boolean muted, resumed, focusGranted;

    public AndroidAudio(Context context, Assets assets) {
        this.context = context.getApplicationContext(); this.assets = assets;
        manager = (AudioManager)context.getSystemService(Context.AUDIO_SERVICE);
        focusRequest = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
            .setAudioAttributes(attributes()).setOnAudioFocusChangeListener(change -> {
                if (change == AudioManager.AUDIOFOCUS_GAIN) { focusGranted = true; startMusic(); }
                else { focusGranted = false; releasePlayers(); }
            }, new Handler(Looper.getMainLooper())).build();
    }
    private static AudioAttributes attributes() {
        return new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_GAME).setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build();
    }
    public void resume() { resumed = true; requestFocus(); }
    public void pause() { resumed = false; releasePlayers(); manager.abandonAudioFocusRequest(focusRequest); focusGranted = false; }
    public void muted(boolean value) {
        muted = value;
        if (value) { releasePlayers(); manager.abandonAudioFocusRequest(focusRequest); focusGranted = false; }
        else if (resumed) requestFocus();
    }
    private void requestFocus() {
        if (muted || !resumed) return;
        focusGranted = manager.requestAudioFocus(focusRequest) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED;
        if (focusGranted) startMusic();
    }
    public void music(String sound) {
        if (track.equals(sound)) return;
        track = sound;
        if (music != null) { music.release(); music = null; }
        startMusic();
    }
    private void startMusic() {
        if (!resumed || muted || !focusGranted || music != null || track.isEmpty()) return;
        music = create(track, true);
    }
    public void effect(String sound) {
        if (!resumed || muted || !focusGranted) return;
        if (effects.size() >= 4) effects.remove(0).release();
        MediaPlayer player = create(sound, false);
        if (player != null) effects.add(player);
    }
    private MediaPlayer create(String sound, boolean looping) {
        MediaPlayer player = new MediaPlayer();
        try (AssetFileDescriptor fd = context.getAssets().openFd(assets.audioPath(sound))) {
            player.setAudioAttributes(attributes());
            player.setDataSource(fd.getFileDescriptor(), fd.getStartOffset(), fd.getLength());
            player.setLooping(looping); player.setVolume(looping ? .35f : .7f, looping ? .35f : .7f);
            player.setOnPreparedListener(p -> { if (resumed && !muted && focusGranted) p.start(); });
            player.setOnCompletionListener(p -> { effects.remove(p); p.release(); });
            player.setOnErrorListener((p, what, extra) -> {
                effects.remove(p); if (music == p) music = null; p.release(); return true;
            });
            player.prepareAsync(); return player;
        } catch (IOException | RuntimeException e) { Log.w("RomanceAcademy", "Audio: " + sound, e); player.release(); return null; }
    }
    private void releasePlayers() {
        if (music != null) { music.release(); music = null; }
        for (MediaPlayer effect : effects) effect.release(); effects.clear();
    }
    public void close() { pause(); }
}
