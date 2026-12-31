# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1231.4862/bodo-darwin-arm64"
  version "2026.1231.4862"
  sha256 "defefca544658f1b7814be927b6809119491ec75191f3ee20e6482f555f369b9"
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
      url "https://cli.bodo-app.com/v/2026.1231.4862/bodo-linux-arm64"
      sha256 "9d92e271188c46fb9ef970521b01f2be6d9ffc9a864cdc7b1ebaa94c0e7c9a5a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1231.4862/bodo-linux-x64"
      sha256 "8b5ec66e4f8ae5f9c98e16e68c82f2c58ad0df713c9f7053e7d5f1e8940300c1"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
