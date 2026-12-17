# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1217.4822/bodo-darwin-arm64"
  version "2026.1217.4822"
  sha256 "a80e1c377d4f9467e6aff112244cabfa0b62a386b90d8f6dbdf9a691ad84ce32"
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
      url "https://cli.bodo-app.com/v/2026.1217.4822/bodo-linux-arm64"
      sha256 "bb1582ec69eb9eb0e4356008f0812b190278c23bec616e99c4201658a376b07e"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1217.4822/bodo-linux-x64"
      sha256 "6df50aad7be437ca5c876933013ac988cb9a24136882d216eb158576cd00337b"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
