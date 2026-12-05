namespace LibraryCompiler.Services;

/// <summary>
/// The IEEE 1076-2008 packages Kmila reads verbatim (C24b): the standard's own sources as GHDL 6 ships
/// them (Apache-2.0, <c>Builtins/IEEE2008/LICENSE</c>), embedded in this assembly. The engine reads each
/// package's declaration and body like a package of the design when a design uses it, so its
/// subprograms run as written instead of through a re-implementation.
/// </summary>
public static class Ieee2008Sources
{
    // Package → its files, the packages it needs first (their files, in order) included: fixed_pkg is an
    // instance of fixed_generic_pkg, whose body uses math_real and the types of fixed_float_types.
    private static readonly Dictionary<string, string[]> Files = new(StringComparer.OrdinalIgnoreCase)
    {
        ["math_real"] = ["math_real.vhdl", "math_real-body.vhdl"],
        ["math_complex"] = ["math_real.vhdl", "math_real-body.vhdl", "math_complex.vhdl", "math_complex-body.vhdl"],
        ["fixed_float_types"] = ["fixed_float_types.vhdl"],
        ["fixed_pkg"] = ["math_real.vhdl", "math_real-body.vhdl", "fixed_float_types.vhdl",
                         "fixed_generic_pkg.vhdl", "fixed_generic_pkg-body.vhdl", "fixed_pkg.vhdl"],
        ["float_pkg"] = ["math_real.vhdl", "math_real-body.vhdl", "fixed_float_types.vhdl",
                         "fixed_generic_pkg.vhdl", "fixed_generic_pkg-body.vhdl", "fixed_pkg.vhdl",
                         "float_generic_pkg.vhdl", "float_generic_pkg-body.vhdl", "float_pkg.vhdl"],
    };

    /// <summary>The packages read verbatim.</summary>
    public static IEnumerable<string> Packages => Files.Keys;

    /// <summary>The texts of <paramref name="package"/> and of the packages it needs, in order, each with the resource name it came from.</summary>
    /// <exception cref="InvalidOperationException">A file of the package is missing from the assembly (a build without its resources).</exception>
    public static IEnumerable<(string File, string Text)> Texts(string package)
    {
        foreach (var file in Files.TryGetValue(package, out var files) ? files : [])
            yield return ($"ieee/{file}", Text(file, package));
    }

    // The embedded sources never change: each is read from the assembly once.
    private static readonly System.Collections.Concurrent.ConcurrentDictionary<string, string> Read = new(StringComparer.OrdinalIgnoreCase);
    private static readonly Lazy<string[]> Resources = new(() => typeof(Ieee2008Sources).Assembly.GetManifestResourceNames());

    private static string Text(string file, string package) => Read.GetOrAdd(file, f =>
    {
        string? resource = Resources.Value.FirstOrDefault(n => n.EndsWith("IEEE2008." + f, StringComparison.OrdinalIgnoreCase));
        using var stream = (resource is null ? null : typeof(Ieee2008Sources).Assembly.GetManifestResourceStream(resource))
            ?? throw new InvalidOperationException($"the IEEE 2008 source \"{f}\" of package ieee.{package} is not embedded in LibraryCompiler (rebuild it with Builtins/IEEE2008)");
        using var reader = new StreamReader(stream);
        return reader.ReadToEnd();
    });
}
