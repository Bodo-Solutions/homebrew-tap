# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1208.4798/bodo-darwin-arm64"
  version "2026.1208.4798"
  sha256 "8516d827c2d3dc71b02dcdd09ac37c8729735bd52a7e181c9fe30abfaad1d64b"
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
      url "https://cli.bodo-app.com/v/2026.1208.4798/bodo-linux-arm64"
      sha256 "84585013bf7810c023208b899f27720378f0b6c07723a4247417bf07e0f2df4e"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1208.4798/bodo-linux-x64"
      sha256 "72fa4e2a5932f209d37c44a5faaf890028675a08cfa1cec4e72738a3bc55a86c"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
