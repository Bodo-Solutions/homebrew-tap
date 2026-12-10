# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1210.4806/bodo-darwin-arm64"
  version "2026.1210.4806"
  sha256 "05b4e27fac46162fdf3368bfa71f26aac2242659ebf6bf44b04b5e23343ea411"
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
      url "https://cli.bodo-app.com/v/2026.1210.4806/bodo-linux-arm64"
      sha256 "eb7172a6706bcc922db7c3d12eb056531744ad2be6760028d6bdbf650f6cac89"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1210.4806/bodo-linux-x64"
      sha256 "0430f92090b59a0cbcfa0bbd39f7e1a9d53b64cfd0377dfe6feca4b0df30b4ab"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
