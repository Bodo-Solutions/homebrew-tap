# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1209.4803/bodo-darwin-arm64"
  version "2026.1209.4803"
  sha256 "4d06756570dee55cec2f8b92ef3f761fac9d88d4fb692f41c466a59d27886064"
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
      url "https://cli.bodo-app.com/v/2026.1209.4803/bodo-linux-arm64"
      sha256 "aac14c05a1abb6de6d4c9053af2e93ecf123240bb17ece4de416396fd5fcae40"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1209.4803/bodo-linux-x64"
      sha256 "708e7e11e008df769826c6ce1eecb06caccfb0f4d2933c05144669ecb69842ad"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
