# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1212.4810/bodo-darwin-arm64"
  version "2026.1212.4810"
  sha256 "8bee2c3cc3139df6e0310ba8cde1570a6fb4ecfb97c1194531022764f670c22e"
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
      url "https://cli.bodo-app.com/v/2026.1212.4810/bodo-linux-arm64"
      sha256 "ae3aa0bafd488b57b39a10c73500797b4d4c2d618612947c0f22d69731b873b2"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1212.4810/bodo-linux-x64"
      sha256 "2f703ac0c88531e3e594ad34e4d623e519f3e0785480bd9cad269843a7710d64"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
