# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1231.4865/bodo-darwin-arm64"
  version "2026.1231.4865"
  sha256 "24af6b0724348567466ca9a1f9ffa7d338f538c90f34a3d6bbe8190adfbeb9b2"
  license :cannot_represent

  livecheck do
    url "https://cli.bodo-app.com/stable/manifest.json"
    regex(/^v?(\d+(?:\.\d+)+(?:-rc)?)$/i)
    strategy :json do |json, regex|
      json["version"]&.[](regex, 1)
    end
  end

  on_macos do
    depends_on arch: :arm64 unless Hardware::CPU.in_rosetta2?
  end

  on_linux do
    on_arm do
      url "https://cli.bodo-app.com/v/2026.1231.4865/bodo-linux-arm64"
      sha256 "0d9744c9dcc24809d1b0671b94f091dc760b541afa501c0d1479544ca23594c6"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1231.4865/bodo-linux-x64"
      sha256 "46e8ecc33f55204288b628033fa5386bc2e477185337617451d4370eadfcd3fb"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
