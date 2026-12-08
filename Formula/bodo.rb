# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1208.4800/bodo-darwin-arm64"
  version "2026.1208.4800"
  sha256 "fabd15a9606fe68bb653c643079400a392a2b9bea45ae4b0ac37225dcc9ce59e"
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
      url "https://cli.bodo-app.com/v/2026.1208.4800/bodo-linux-arm64"
      sha256 "4473c6e62a34f20e5dac926153e2f3dca3a3b9dfe3072daf740b58c00f535c15"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1208.4800/bodo-linux-x64"
      sha256 "5165f1dcbf7456b43768ae2f75dcc22a826d321ec971f2550978a7ba5168be83"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
