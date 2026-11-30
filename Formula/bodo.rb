# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1130.4784/bodo-darwin-arm64"
  version "2026.1130.4784"
  sha256 "636b2369c4e8a8466f40f29b1fe3d0a5b31693e284fe26b41d97580ccc80a286"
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
      url "https://cli.bodo-app.com/v/2026.1130.4784/bodo-linux-arm64"
      sha256 "8e1b1eab7e800f9ee04c2f963ed34dffae87877dc21d955c0be1e1aea0d03486"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1130.4784/bodo-linux-x64"
      sha256 "387e6e34be97eb56ff30d71a307e1c47d0c8487dfa1d2d11196ed74970eb3404"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
