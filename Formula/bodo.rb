# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1225.4843/bodo-darwin-arm64"
  version "2026.1225.4843"
  sha256 "71f1e1548cc686da9d91b2bdb6c76f761b215ee936e1ec9f27850e3355d6836f"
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
      url "https://cli.bodo-app.com/v/2026.1225.4843/bodo-linux-arm64"
      sha256 "9acffa7d7498fc32865baa5bda1fa29cf2bab4ccdc89a3f1dcbdbb218121b593"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1225.4843/bodo-linux-x64"
      sha256 "6711f7ce541c9b43c9d72aa4b736838244c09a6a919a27258c456fd54b0d3b95"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
