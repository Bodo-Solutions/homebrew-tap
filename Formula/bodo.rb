# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1205.4795/bodo-darwin-arm64"
  version "2026.1205.4795"
  sha256 "dcfd135873078ee519592ba3376288038f652dc122454607e7759b526e3c301d"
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
      url "https://cli.bodo-app.com/v/2026.1205.4795/bodo-linux-arm64"
      sha256 "0e33e4bd9ccf07623eddee268bc8e38166df61b64d64b9e4ce8686bd10ec8460"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1205.4795/bodo-linux-x64"
      sha256 "9ef07aedd3347f27c3684d072a46d723917eafb89d7116a9985d451979f86d65"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
