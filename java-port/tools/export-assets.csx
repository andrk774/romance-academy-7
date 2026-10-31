using System;
using System.IO;
using System.Text;
using System.Linq;
using UndertaleModLib.Models;
using UndertaleModLib.Util;

EnsureDataLoaded();
var root = Path.Combine(Path.GetDirectoryName(FilePath), "java-port", "src", "main", "resources", "assets");
Directory.CreateDirectory(Path.Combine(root, "sprites"));
Directory.CreateDirectory(Path.Combine(root, "audio"));
var manifest = new StringBuilder();
using (var worker = new TextureWorker())
{
    foreach (var sprite in Data.Sprites)
    {
        string name = sprite.Name.Content;
        var folder = Path.Combine(root, "sprites", name);
        Directory.CreateDirectory(folder);
        manifest.AppendLine(name + ".frames=" + sprite.Textures.Count);
        manifest.AppendLine(name + ".width=" + sprite.Width);
        manifest.AppendLine(name + ".height=" + sprite.Height);
        manifest.AppendLine(name + ".originX=" + sprite.OriginX);
        manifest.AppendLine(name + ".originY=" + sprite.OriginY);
        for (int i = 0; i < sprite.Textures.Count; i++)
        {
            var texture = sprite.Textures[i]?.Texture;
            if (texture != null) worker.ExportAsPNG(texture, Path.Combine(folder, i + ".png"), null, true);
        }
    }
}
foreach (var sound in Data.Sounds)
{
    if (sound.AudioFile == null) throw new Exception("Missing embedded sound: " + sound.Name.Content);
    var bytes = sound.AudioFile.Data;
    var magic = Encoding.ASCII.GetString(bytes, 0, Math.Min(4, bytes.Length));
    var ext = magic == "RIFF" ? ".wav" : magic == "OggS" ? ".ogg" : ".bin";
    File.WriteAllBytes(Path.Combine(root, "audio", sound.Name.Content + ext), bytes);
    manifest.AppendLine("audio." + sound.Name.Content + "=" + sound.Name.Content + ext);
}
File.WriteAllText(Path.Combine(root, "manifest.properties"), manifest.ToString(), new UTF8Encoding(false));
var layout = new StringBuilder();
foreach (var obj in Data.GameObjects)
    layout.AppendLine("object." + obj.Name.Content + ".sprite=" + obj.Sprite?.Name?.Content);
foreach (var room in Data.Rooms)
    foreach (var inst in room.GameObjects)
        layout.AppendLine(room.Name.Content + "." + inst.InstanceID + "=" + inst.ObjectDefinition?.Name?.Content + "," + inst.X + "," + inst.Y);
File.WriteAllText(Path.Combine(root, "original-layout.properties"), layout.ToString(), new UTF8Encoding(false));
Console.WriteLine("Exported " + Data.Sprites.Count + " sprites and " + Data.Sounds.Count + " sounds to " + root);
