# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1216.4821/bodo-darwin-arm64"
  version "2026.1216.4821"
  sha256 "351018de3377a80149c4feecff889397549508439ae6d390820dd7675c63f29b"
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
      url "https://cli.bodo-app.com/v/2026.1216.4821/bodo-linux-arm64"
      sha256 "2f8c980d09b31e039fe7f122854f618c4dde9eeb42783db83778d599476a216a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1216.4821/bodo-linux-x64"
      sha256 "89f722c994c97c5f50480159d7e464862cc62b07056d36669ef0e2b4d7a3af85"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
