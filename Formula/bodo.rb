# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1224.4840/bodo-darwin-arm64"
  version "2026.1224.4840"
  sha256 "7e42291e650f5a0383d80083cb331de7ae0a0f367648941eb2b3a14c80cf1d60"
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
      url "https://cli.bodo-app.com/v/2026.1224.4840/bodo-linux-arm64"
      sha256 "57baca12302155d26ccd41f528c7a1fc7415dcf83d2a0c0415365f65cae47d6c"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1224.4840/bodo-linux-x64"
      sha256 "ebfe7748c3d5e1330b0ed83ec2588d87e3f9114bac4940f82f96d3258473c462"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
