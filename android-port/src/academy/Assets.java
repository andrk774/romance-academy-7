package academy;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.*;
import android.util.LruCache;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.Properties;

/** Android adapter for the same original resources used by the desktop port. */
public final class Assets {
    private static AssetManager manager;
    private final Properties manifest;
    private final Paint bitmapPaint = new Paint();
    private final LruCache<String, Bitmap> cache = new LruCache<String, Bitmap>(48 * 1024 * 1024) {
        @Override protected int sizeOf(String key, Bitmap bitmap) { return bitmap.getAllocationByteCount(); }
        // Do not recycle evicted images: the hardware renderer may still reference them.
    };

    public Assets(Context context) {
        manager = context.getApplicationContext().getAssets();
        manifest = properties("/assets/manifest.properties");
        bitmapPaint.setFilterBitmap(false);
    }

    public static Properties properties(String path) {
        Properties values = new Properties();
        try (Reader in = new InputStreamReader(open(path), StandardCharsets.UTF_8)) { values.load(in); }
        catch (IOException e) { throw new IllegalStateException("Missing game resource: " + path, e); }
        return values;
    }

    public static InputStream open(String path) throws IOException {
        if (manager == null) throw new IOException("Assets have not been initialized");
        return manager.open(path.startsWith("/") ? path.substring(1) : path);
    }

    public int number(String name, String field) {
        String value = manifest.getProperty(name + "." + field);
        if (value == null) throw new IllegalArgumentException("Unknown sprite: " + name + "." + field);
        return Integer.parseInt(value);
    }
    public int frames(String sprite) { return number(sprite, "frames"); }
    public Bitmap frame(String sprite, int index) {
        String path = "assets/sprites/" + sprite + "/" + Math.floorMod(index, frames(sprite)) + ".png";
        Bitmap bitmap = cache.get(path);
        if (bitmap != null) return bitmap;
        try (InputStream in = open(path)) {
            BitmapFactory.Options options = new BitmapFactory.Options(); options.inScaled = false;
            bitmap = BitmapFactory.decodeStream(in, null, options);
        } catch (IOException e) { throw new IllegalStateException(e); }
        if (bitmap == null) throw new IllegalStateException("Invalid PNG: " + path);
        cache.put(path, bitmap); return bitmap;
    }
    public void draw(Canvas canvas, String sprite, int frame, float x, float y, float scale) {
        Bitmap bitmap = frame(sprite, frame);
        float left = x - number(sprite, "originX") * scale, top = y - number(sprite, "originY") * scale;
        canvas.drawBitmap(bitmap, null, new RectF(left, top, left + bitmap.getWidth() * scale, top + bitmap.getHeight() * scale), bitmapPaint);
    }
    public void stretch(Canvas canvas, String sprite, int frame, float x, float y, float width, float height) {
        canvas.drawBitmap(frame(sprite, frame), null, new RectF(x, y, x + width, y + height), bitmapPaint);
    }
    public String audioPath(String sound) { return "assets/audio/" + manifest.getProperty("audio." + sound); }
    public void trim() { cache.evictAll(); }
}
