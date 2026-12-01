# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1201.4787/bodo-darwin-arm64"
  version "2026.1201.4787"
  sha256 "96dee38c86a512919e8e9d4a94ee21c9a3cb6c872fb658b9fa21fa0b560e1cc8"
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
      url "https://cli.bodo-app.com/v/2026.1201.4787/bodo-linux-arm64"
      sha256 "04330f43e9b91f85b3197c8f9bccffcbc0805ea971309dca51bed7c47349e866"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1201.4787/bodo-linux-x64"
      sha256 "298ba1dd8bf964b305f89e5efad9a90b269b49b11a6fac7e6ac78cdc6f3a488e"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
