# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1218.4828/bodo-darwin-arm64"
  version "2026.1218.4828"
  sha256 "4d646db278cab3bd0dba14034f325a6d5b49ee2f22c14bb9b1f06a692896318a"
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
      url "https://cli.bodo-app.com/v/2026.1218.4828/bodo-linux-arm64"
      sha256 "c870706a3ac4be9515e43804a2453bb504450b651ce824d33e0df86899a8950e"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1218.4828/bodo-linux-x64"
      sha256 "927ada1bca537d8751e919f1e93f7362dd84f22dd46d396b794d52fb85bca383"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
