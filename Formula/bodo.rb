# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1215.4815/bodo-darwin-arm64"
  version "2026.1215.4815"
  sha256 "685c1cf0f62167ed3db9c73e9378afa9bbc61b22e1eecb477dab92eda7c57939"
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
      url "https://cli.bodo-app.com/v/2026.1215.4815/bodo-linux-arm64"
      sha256 "e73df547009fc5dafda0dc97f22f18a82de2fed02b4ce5116bce5b96848b05ec"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1215.4815/bodo-linux-x64"
      sha256 "a96fbc518c425dd85c95a6c757ed9d34753c2c53f4927380e0d49b0b874230ff"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
