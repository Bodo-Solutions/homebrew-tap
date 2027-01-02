# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.102.4879/bodo-darwin-arm64"
  version "2027.102.4879"
  sha256 "e2122cd36e2ce7056b150137d7d9fadca28b891c8544f3049cd7922d3ba9f78e"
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
      url "https://cli.bodo-app.com/v/2027.102.4879/bodo-linux-arm64"
      sha256 "087935830138a990ccd90f756aa887ec25ff101e50d5505a31cad3bd89a57a36"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.102.4879/bodo-linux-x64"
      sha256 "3b3f22645b7db9d2a3ec99c458d1fcecad3dbe6bae93d5b8f9256490417e55e7"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
