# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1213.4811/bodo-darwin-arm64"
  version "2026.1213.4811"
  sha256 "684c597ea65722ae8968eaa00dfd06c13f58210360205021296dac0ce95ac7cf"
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
      url "https://cli.bodo-app.com/v/2026.1213.4811/bodo-linux-arm64"
      sha256 "e7d450046bbbb32c225a0a27adbda9b9b476a9e828de88770482826f7bcde9e6"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1213.4811/bodo-linux-x64"
      sha256 "8b71130bbcc1ec2615c27ffa2632790a1aa8abebd337ea7c7e3505a70ba1444f"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
