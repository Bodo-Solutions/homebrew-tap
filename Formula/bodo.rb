# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1225.4842/bodo-darwin-arm64"
  version "2026.1225.4842"
  sha256 "d0b2e49bf16fbfef5de18d6e2a2788ff10dfd7894606b8d8b375494ac5629564"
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
      url "https://cli.bodo-app.com/v/2026.1225.4842/bodo-linux-arm64"
      sha256 "f6ceb77ea9648e1a3f194e45a44e6c70627ea6d08f8691b179e93d023ea2b12f"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1225.4842/bodo-linux-x64"
      sha256 "f178b8ce01319fb958cd6e65144c2aa513259a369f8c65bd319a7d43e22e1024"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
