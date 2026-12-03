# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1203.4793/bodo-darwin-arm64"
  version "2026.1203.4793"
  sha256 "28c75881ca85d144aa3160efaf47b8b6652a81a0e76a9174f098a47998d4d537"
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
      url "https://cli.bodo-app.com/v/2026.1203.4793/bodo-linux-arm64"
      sha256 "f98eb1656d7b44c6926bcf72a254dd79de08fb9645393d8c4e84aaaa5d0ad1f5"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1203.4793/bodo-linux-x64"
      sha256 "25235832282ca20ab23eb444ba1e766358805ece940aeacfefc9dcbdb33145b0"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
