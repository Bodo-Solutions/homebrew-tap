# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1203.4792/bodo-darwin-arm64"
  version "2026.1203.4792"
  sha256 "d65e3b1bfd89a7ee5392ebf4421df7c439f55a133329ebfaacfc8ff031cdc398"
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
      url "https://cli.bodo-app.com/v/2026.1203.4792/bodo-linux-arm64"
      sha256 "c380b792c95c1f072b83ea13c98a643928ef527bd8809e4ffc997cf0911dfa82"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1203.4792/bodo-linux-x64"
      sha256 "3589375f187dbcff967d77adf3c4b097811c7c0d7c3186515591de4d15f44634"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
