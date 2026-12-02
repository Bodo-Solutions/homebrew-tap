# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1202.4791/bodo-darwin-arm64"
  version "2026.1202.4791"
  sha256 "3fa043c64ad6037ce5620cb585369b4b12c7e9d096761e2191203ce386adcc3a"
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
      url "https://cli.bodo-app.com/v/2026.1202.4791/bodo-linux-arm64"
      sha256 "3bc17b9a705b5da120d00406540f841bce78e03a726479f1e62ccdb5ada9a0d6"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1202.4791/bodo-linux-x64"
      sha256 "e2aa318d933b7421e7f450dfeb93715a08584aedb12dedb25af53085adb9bb36"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
