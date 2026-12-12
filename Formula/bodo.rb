# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1212.4809/bodo-darwin-arm64"
  version "2026.1212.4809"
  sha256 "9f7029a21ee5c2dcbeee80b05ca497c0c7cc48fd4f7c8ae27d499ef0f8aa5357"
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
      url "https://cli.bodo-app.com/v/2026.1212.4809/bodo-linux-arm64"
      sha256 "f28862458bdee25d11020025b4aca0ce027367553d72ba092dbc51c1738d6d02"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1212.4809/bodo-linux-x64"
      sha256 "78faf5563e26eb6110f083bc61c8d2c350050251f6b4e821b324e44ca0946003"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
