using System.Runtime.CompilerServices;

using Perron.Bench.Registry;

namespace Perron.Bench.Tests;

/// <summary>
/// Every foreign server in the registry is named in THIRD-PARTY-NOTICES.md with its license and, if pinned, its
/// version (task 5.2), so a new server cannot enter the benchmark without a notice.
/// </summary>
public sealed class ThirdPartyNoticesTests
{
    private const string RepositoryVersion = "repository";

    [Fact]
    public void EveryForeignServer_IsListed_WithLicenseAndVersion()
    {
        var notices = File.ReadAllText(RepositoryFile("THIRD-PARTY-NOTICES.md"));
        var foreign = ServerRegistry.Load(RepositoryFile("bench/servers.json")).Servers
            .Where(server => server.Version != RepositoryVersion)
            .ToList();

        Assert.NotEmpty(foreign);
        Assert.All(foreign, server =>
        {
            var row = notices.Split('\n').FirstOrDefault(line => line.StartsWith($"| `{server.Id}` |", StringComparison.Ordinal));
            Assert.True(row is not null, $"{server.Id} is missing in THIRD-PARTY-NOTICES.md");
            // | ID | Project | Version | License | Copyright |
            var cells = row.Split('|').Select(cell => cell.Trim()).ToList();
            Assert.False(string.IsNullOrEmpty(cells[4]), $"{server.Id}: license is missing");
            Assert.False(string.IsNullOrEmpty(cells[5]), $"{server.Id}: copyright is missing");
            if (!server.Hosted)
            {
                Assert.Equal(server.Version, cells[3]);
            }
        });
    }

    [Fact]
    public void Readme_LinksTheNotices()
    {
        Assert.Contains("(THIRD-PARTY-NOTICES.md)", File.ReadAllText(RepositoryFile("README.md")));
    }

    private static string RepositoryFile(string path, [CallerFilePath] string callerFile = "") =>
        Path.GetFullPath(Path.Combine(Path.GetDirectoryName(callerFile)!, "..", "..", path));
}
