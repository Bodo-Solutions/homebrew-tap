# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.101.4871/bodo-darwin-arm64"
  version "2027.101.4871"
  sha256 "7a09779ae5ad3461c329202416d325c24d865734f90b22334a6d538608930364"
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
      url "https://cli.bodo-app.com/v/2027.101.4871/bodo-linux-arm64"
      sha256 "6aee6027a9124948b8644dcb1fa0386ed87f9e59cee911ae990a9e2ed9b296f7"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.101.4871/bodo-linux-x64"
      sha256 "0128826fe26a2434069d9b730464ddc1bb8a15df056dbf96db137aa22f82984a"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
