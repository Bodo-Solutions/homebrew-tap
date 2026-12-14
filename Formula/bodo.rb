# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1214.4812/bodo-darwin-arm64"
  version "2026.1214.4812"
  sha256 "3e87a1a73b24afe85ce7ac669cce988f9d8fc116d5cac7fdcbd2e6be78ce1c23"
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
      url "https://cli.bodo-app.com/v/2026.1214.4812/bodo-linux-arm64"
      sha256 "d1f8c5d03e8bc9a0b39292c1913cafa020239bf3766cd2411f581e3e6437d5d1"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1214.4812/bodo-linux-x64"
      sha256 "f6f0ed06eec8f48479ba3ae6f4e021c2cd40ad0ff9563aff99c998457c0eac14"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
