# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1129.4777/bodo-darwin-arm64"
  version "2026.1129.4777"
  sha256 "fcf668da6952ab837f1de9fcddff66470a434c552dc9261276568ce6892c982e"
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
      url "https://cli.bodo-app.com/v/2026.1129.4777/bodo-linux-arm64"
      sha256 "27a15d2de2ad3ef6b88527a83d239ff1b8c92efc4e042c45ed73c5d63c9c80db"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1129.4777/bodo-linux-x64"
      sha256 "1087fa81c582bf376c7f26a90f62fc750d8959d83730b405d2e84f88475bf19c"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
