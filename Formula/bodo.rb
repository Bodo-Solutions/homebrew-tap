# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1220.4832/bodo-darwin-arm64"
  version "2026.1220.4832"
  sha256 "379311ca765679d967d5d6f408558bb19f8a5dd10588c5421d19babecaf8361a"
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
      url "https://cli.bodo-app.com/v/2026.1220.4832/bodo-linux-arm64"
      sha256 "f19341d0f258298b5d19722feb3afda148d9073eb7deb8cdee92464d22333ffb"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1220.4832/bodo-linux-x64"
      sha256 "3c8d1cb1facbba4ed9dbcde12a1a941c4773e2931e86b44e319a28fbe4dd1be0"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
