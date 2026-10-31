using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using Newtonsoft.Json;
using UndertaleModLib.Models;
using UndertaleModLib.Util;

EnsureDataLoaded();
var root = Path.Combine(Path.GetDirectoryName(FilePath), "bytecode-review");
var asm = Path.Combine(root, "assembly");
Directory.CreateDirectory(asm);
var errors = new List<string>();
foreach (var code in Data.Code)
{
    try { File.WriteAllText(Path.Combine(asm, code.Name.Content + ".asm"), code.Disassemble(Data.Variables, Data.CodeLocals?.For(code))); }
    catch (Exception ex) { errors.Add(code.Name.Content + ": " + ex); }
}
var metadata = new {
    General = new { Data.GeneralInfo.BytecodeVersion, FileName = Data.GeneralInfo.FileName?.Content, Name = Data.GeneralInfo.Name?.Content,
        Data.GeneralInfo.Major, Data.GeneralInfo.Minor, Data.GeneralInfo.Release, Data.GeneralInfo.Build,
        RoomOrder = Data.GeneralInfo.RoomOrder.Select(r => r.ToString()).ToArray() },
    Code = Data.Code.Select(c => new { Name = c.Name.Content, c.Length, Instructions = c.Instructions.Count }).ToArray(),
    Scripts = Data.Scripts.Select(s => new { Name = s.Name.Content, Code = s.Code?.Name?.Content }).ToArray(),
    Objects = Data.GameObjects.Select((o, i) => new { Index = i, Name = o.Name.Content, o.Persistent, Parent = o.ParentId?.Name?.Content,
        Events = o.Events.SelectMany((list, type) => list.Select(e => new { Type = type, Subtype = e.EventSubtype, Code = e.Actions.Select(a => a.CodeId?.Name?.Content).ToArray() })).ToArray()
    }).ToArray(),
    Rooms = Data.Rooms.Select((r, i) => new { Index = i, Name = r.Name.Content, r.Width, r.Height, r.Speed, CreationCode = r.CreationCodeId?.Name?.Content,
        Instances = r.GameObjects.Select(o => new { o.InstanceID, Object = o.ObjectDefinition?.Name?.Content, CreationCode = o.CreationCode?.Name?.Content }).ToArray()
    }).ToArray(),
    Functions = Data.Functions.Select(f => f.Name.Content).ToArray(),
    Extensions = Data.Extensions.Select(e => e.Name.Content).ToArray(),
    Errors = errors
};
File.WriteAllText(Path.Combine(root, "metadata.json"), JsonConvert.SerializeObject(metadata, Formatting.Indented, new JsonSerializerSettings { ReferenceLoopHandling = ReferenceLoopHandling.Ignore }));
Console.WriteLine("Exported " + Data.Code.Count + " assembly entries; errors: " + errors.Count);
