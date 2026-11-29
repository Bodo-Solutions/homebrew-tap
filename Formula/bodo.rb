# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1129.4778/bodo-darwin-arm64"
  version "2026.1129.4778"
  sha256 "b610106fa8d71114d880112f158c861c12ff4a5540b41671d02308d7ee9b33eb"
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
      url "https://cli.bodo-app.com/v/2026.1129.4778/bodo-linux-arm64"
      sha256 "a32799d60faf07b546e9de90041bfa28dea4eb83f2c621eb9f49330e9325963e"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1129.4778/bodo-linux-x64"
      sha256 "6d70a8ea286499252627c356aafec90b0985299dd166a89e87d9ee962e8b3959"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
