# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1210.4807/bodo-darwin-arm64"
  version "2026.1210.4807"
  sha256 "d77830510277a0736dfafb41be1ae70cebb25b1ba3e94aca705643062970c85f"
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
      url "https://cli.bodo-app.com/v/2026.1210.4807/bodo-linux-arm64"
      sha256 "83a5d0225f3cd566bdd31c94ffec42f3d7e45426122057d9e6d1a802873138af"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1210.4807/bodo-linux-x64"
      sha256 "773452a4ff6213a33180c4cba6ad2b8cc5b430243d808c8bf048d23e21be5038"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
