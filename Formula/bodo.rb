# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1204.4794/bodo-darwin-arm64"
  version "2026.1204.4794"
  sha256 "cd4a1eef41ac1ff4ed2b5cf86e4510fd847b9fcccd906d4c5acb9e70536fb074"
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
      url "https://cli.bodo-app.com/v/2026.1204.4794/bodo-linux-arm64"
      sha256 "40f622d0f7807c24d1a53a534a8bbf58bbf645c36f8cdbcba1a1a48210859925"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1204.4794/bodo-linux-x64"
      sha256 "898b47354eedffc288161813e46c938fa80fdbfdc3335c88999952a4b77c02b5"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
