package academy;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import javax.imageio.ImageIO;

/** Original raster frames, exported with their full canvas and origin. */
public final class Assets {
    private final Properties manifest = properties("/assets/manifest.properties");
    private final LinkedHashMap<String, BufferedImage> cache = new LinkedHashMap<String, BufferedImage>(64, .75f, true);
    private long cacheBytes;
    private static final long CACHE_LIMIT = 128L * 1024 * 1024;

    public static InputStream stream(String path) throws IOException {
        InputStream in = Assets.class.getResourceAsStream(path);
        if (in == null) throw new FileNotFoundException("Missing packaged resource: " + path);
        return in;
    }

    public static Properties properties(String path) {
        Properties result = new Properties();
        try (Reader reader = new InputStreamReader(stream(path), StandardCharsets.UTF_8)) {
            result.load(reader);
        } catch (IOException ex) { throw new IllegalStateException("Cannot load " + path, ex); }
        return result;
    }

    public int number(String sprite, String field) {
        String value = manifest.getProperty(sprite + "." + field);
        if (value == null) throw new IllegalArgumentException("Unknown sprite field: " + sprite + "." + field);
        return Integer.parseInt(value);
    }

    public int frames(String sprite) { return number(sprite, "frames"); }

    public synchronized BufferedImage frame(String sprite, int index) {
        int normalized = Math.floorMod(index, frames(sprite));
        String path = "/assets/sprites/" + sprite + "/" + normalized + ".png";
        BufferedImage image = cache.get(path);
        if (image != null) return image;
        try (InputStream in = stream(path)) {
            image = ImageIO.read(in);
            if (image == null) throw new IOException("Invalid PNG: " + path);
        } catch (IOException ex) { throw new IllegalStateException(ex); }
        cache.put(path, image);
        cacheBytes += (long)image.getWidth() * image.getHeight() * 4;
        Iterator<Map.Entry<String, BufferedImage>> iter = cache.entrySet().iterator();
        while (cacheBytes > CACHE_LIMIT && cache.size() > 1) {
            BufferedImage old = iter.next().getValue();
            cacheBytes -= (long)old.getWidth() * old.getHeight() * 4;
            iter.remove();
        }
        return image;
    }

    public void draw(Graphics2D g, String sprite, int frame, double x, double y, double scale) {
        BufferedImage image = frame(sprite, frame);
        int left = (int)Math.round(x - number(sprite, "originX") * scale);
        int top = (int)Math.round(y - number(sprite, "originY") * scale);
        g.drawImage(image, left, top, (int)Math.round(image.getWidth() * scale), (int)Math.round(image.getHeight() * scale), null);
    }

    public void stretch(Graphics2D g, String sprite, int frame, int x, int y, int w, int h) {
        g.drawImage(frame(sprite, frame), x, y, w, h, null);
    }

    public String audioPath(String name) {
        String file = manifest.getProperty("audio." + name);
        if (file == null) throw new IllegalArgumentException("Unknown audio: " + name);
        return "/assets/audio/" + file;
    }

    public Set<String> spriteNames() {
        Set<String> names = new TreeSet<String>();
        for (String key : manifest.stringPropertyNames())
            if (key.endsWith(".frames")) names.add(key.substring(0, key.length() - 7));
        return names;
    }

    public Set<String> soundNames() {
        Set<String> names = new TreeSet<String>();
        for (String key : manifest.stringPropertyNames())
            if (key.startsWith("audio.")) names.add(key.substring(6));
        return names;
    }
}
