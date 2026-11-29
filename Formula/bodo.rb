# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1129.4776/bodo-darwin-arm64"
  version "2026.1129.4776"
  sha256 "97a442454f9b1122d1f77e1e7b9aead7120e98500ec57f498658cff63255b922"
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
      url "https://cli.bodo-app.com/v/2026.1129.4776/bodo-linux-arm64"
      sha256 "17cccf63260d72d41a3154e646d01e03661bb1bebdbdf302692f92574e5ca806"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1129.4776/bodo-linux-x64"
      sha256 "3b2f9fdda1c3159ad9df7d8f0a1d5276e8d01cdb9c2766fd0063941872f08262"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
