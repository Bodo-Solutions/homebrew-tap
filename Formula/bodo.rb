# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1231.4863/bodo-darwin-arm64"
  version "2026.1231.4863"
  sha256 "c421c9f304ecb6b9d65d7c62fd62252a980200d4327103d282d24cf1cfe9aa72"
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
      url "https://cli.bodo-app.com/v/2026.1231.4863/bodo-linux-arm64"
      sha256 "702925c5f67da27a5bb2836d74ba0748920e472b57a5193494dbce91e8d54c2e"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1231.4863/bodo-linux-x64"
      sha256 "9335e054a6389ab273563b23af660d16e92a67fc21fae3bb7600c3fbd1ad58ef"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
