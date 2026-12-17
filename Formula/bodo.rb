# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1217.4824/bodo-darwin-arm64"
  version "2026.1217.4824"
  sha256 "d476495342e16569f0cdf5545ff1339ab61fd86a343b79a1a54aba496fcb1de3"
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
      url "https://cli.bodo-app.com/v/2026.1217.4824/bodo-linux-arm64"
      sha256 "e1a1815f6154a157774350f39789d251cb3292e0ecae3e9c3247aeb89e93cf06"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1217.4824/bodo-linux-x64"
      sha256 "10d5e09f156c59891e8189fc3e97cc372617aa6165b94a91039c1d3ac2f584d7"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
