# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.102.4880/bodo-darwin-arm64"
  version "2027.102.4880"
  sha256 "f67e0902ed9300a806d108ba1abde158f8b9730b31c8c382d1050e185d1c32e7"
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
      url "https://cli.bodo-app.com/v/2027.102.4880/bodo-linux-arm64"
      sha256 "1f213f5e6f8041afea37f5e8612ce69dd01557046af0be143dadb1037937c3aa"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.102.4880/bodo-linux-x64"
      sha256 "ec68bc056de9c76d0e7a34874cdce959cd72a0b5e47feda9cf5415f44b1346b7"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
