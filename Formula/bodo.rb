# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1231.4868/bodo-darwin-arm64"
  version "2026.1231.4868"
  sha256 "37760321739fdabc07b8430e49967414469f4d178d827047ed8416d916c77bdb"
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
      url "https://cli.bodo-app.com/v/2026.1231.4868/bodo-linux-arm64"
      sha256 "804b3e434b2cc3495a12de7a0ce99f2605405c26283f5a6157e8b6d4576f1f51"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1231.4868/bodo-linux-x64"
      sha256 "f32e254bafc656177d27567bbd5642e090b2fc7281a0391061de331d1af7f70d"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
