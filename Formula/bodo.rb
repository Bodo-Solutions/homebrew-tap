# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1129.4779/bodo-darwin-arm64"
  version "2026.1129.4779"
  sha256 "11eb20b29f6c635660f1818fcad139728325bb67e637f850bc40d6a9a61c9440"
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
      url "https://cli.bodo-app.com/v/2026.1129.4779/bodo-linux-arm64"
      sha256 "ffa4f96cc5881aeac8d733130dd59de46685c318a7a01688b03064e91256c725"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1129.4779/bodo-linux-x64"
      sha256 "173394a84db67fe76c939c945ac9daece56e48aa043bd7c5f30098060efd7063"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
