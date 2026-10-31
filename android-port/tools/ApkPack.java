import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;

/** ZIP packaging with portable paths and actual STORED WAV entries (not level-0 DEFLATE). */
public final class ApkPack {
    private static void transfer(InputStream in, OutputStream out) throws IOException {
        byte[] buffer = new byte[32768]; int count;
        while ((count = in.read(buffer)) != -1) out.write(buffer, 0, count);
    }
    private static void asset(ZipOutputStream zip, Path file, String name, boolean stored) throws IOException {
        ZipEntry entry = new ZipEntry(name);
        if (stored) {
            CRC32 crc = new CRC32();
            try (InputStream in = new CheckedInputStream(Files.newInputStream(file), crc)) {
                byte[] buffer = new byte[32768]; while (in.read(buffer) != -1) { }
            }
            entry.setMethod(ZipEntry.STORED); entry.setSize(Files.size(file)); entry.setCrc(crc.getValue());
        }
        zip.putNextEntry(entry);
        try (InputStream in = Files.newInputStream(file)) { transfer(in, zip); }
        zip.closeEntry();
    }
    public static void main(String[] args) throws Exception {
        Path resources = Paths.get(args[1]), dex = Paths.get(args[2]);
        try (ZipFile base = new ZipFile(args[0]);
             ZipOutputStream zip = new ZipOutputStream(new BufferedOutputStream(Files.newOutputStream(Paths.get(args[3]))))) {
            Enumeration<? extends ZipEntry> entries = base.entries();
            while (entries.hasMoreElements()) {
                ZipEntry old = entries.nextElement(); ZipEntry entry = new ZipEntry(old.getName().replace('\\', '/'));
                if (old.getMethod() == ZipEntry.STORED) { entry.setMethod(ZipEntry.STORED); entry.setSize(old.getSize()); entry.setCrc(old.getCrc()); }
                zip.putNextEntry(entry);
                try (InputStream in = base.getInputStream(old)) { transfer(in, zip); }
                zip.closeEntry();
            }
            List<Path> files = new ArrayList<Path>();
            try (java.util.stream.Stream<Path> paths = Files.walk(resources)) { paths.filter(Files::isRegularFile).sorted().forEach(files::add); }
            for (Path file : files) {
                String name = "assets/" + resources.relativize(file).toString().replace('\\', '/');
                asset(zip, file, name, name.endsWith(".wav"));
            }
            try (DirectoryStream<Path> paths = Files.newDirectoryStream(dex, "*.dex")) {
                for (Path file : paths) asset(zip, file, file.getFileName().toString(), false);
            }
        }
    }
}
