# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1228.4853/bodo-darwin-arm64"
  version "2026.1228.4853"
  sha256 "cb99fb140f70c9625e1fed9cfd60c0637cddaf7edd35bf77ed3f6d6d92d46cc0"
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
      url "https://cli.bodo-app.com/v/2026.1228.4853/bodo-linux-arm64"
      sha256 "f9150c7b678c64d81e0187e3ad92fdcce3923387c63db7c991d32f8a00c3143f"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1228.4853/bodo-linux-x64"
      sha256 "359d41235e11c3d195250841287e52a21226f911619999d8e2004d2f9c75a540"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
