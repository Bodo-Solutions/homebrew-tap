# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.101.4875/bodo-darwin-arm64"
  version "2027.101.4875"
  sha256 "d32dd318fca8f850d3af0418c491b3b229cf26e213601b7c86fa9078c83a7c9e"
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
      url "https://cli.bodo-app.com/v/2027.101.4875/bodo-linux-arm64"
      sha256 "aa03b1dd7b8c9e7950e20deb47603992515ecc7aa83765a1f8e9c9372863c2c3"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.101.4875/bodo-linux-x64"
      sha256 "db23d65e1e61b0c5e12a92857a1cf8cc69ffc1022558dc7ef3b8783eabfbe428"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
