# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1215.4816/bodo-darwin-arm64"
  version "2026.1215.4816"
  sha256 "33dc664b6a7270ef84cf67948af7fb3a03766ada03069a38a88831d64b6be1fc"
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
      url "https://cli.bodo-app.com/v/2026.1215.4816/bodo-linux-arm64"
      sha256 "99b30e7ad2d46f00df61dbd318e58b468088aaae099ffa769988d171179f5ed8"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1215.4816/bodo-linux-x64"
      sha256 "455fc3d5c233d92edc66d9b8744d369c6d552b73db1dc437d82ca25678f77506"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
