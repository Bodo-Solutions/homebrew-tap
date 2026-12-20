# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1220.4834/bodo-darwin-arm64"
  version "2026.1220.4834"
  sha256 "3988b147c603d441794cf53e677fda9a7cb71f8fdb5aed41310ea56078750707"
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
      url "https://cli.bodo-app.com/v/2026.1220.4834/bodo-linux-arm64"
      sha256 "9c5c60006620f3374e0b6141593a780570aeeeb7d138724c40320d01acd58e42"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1220.4834/bodo-linux-x64"
      sha256 "85cf9d48ab0a4692e1184377b201ee0d70c1124b60f5ce26f1348dd6e3923e51"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
