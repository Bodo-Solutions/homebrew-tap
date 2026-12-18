# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1218.4825/bodo-darwin-arm64"
  version "2026.1218.4825"
  sha256 "13e048944f544b8743898f9936ef799307cbeae59d46d25b3a76e3bf372a279e"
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
      url "https://cli.bodo-app.com/v/2026.1218.4825/bodo-linux-arm64"
      sha256 "d6aad6637d98eac1219b96246f21e8148e3073ed42e66f53d38a1f41f429f17d"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1218.4825/bodo-linux-x64"
      sha256 "47e7a490182bf6c8579dd5dd075ffe4a26fc8a9987199062ee2b52169197648e"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
