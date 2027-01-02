# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.102.4876/bodo-darwin-arm64"
  version "2027.102.4876"
  sha256 "6076d82e93fc104294518a646fa610e4e456abe81981d16ee008906b714f6b97"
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
      url "https://cli.bodo-app.com/v/2027.102.4876/bodo-linux-arm64"
      sha256 "eca5b11af468843d2c3b70b2c0a7d99a17ea8876167019761ca051cd71bcde1a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.102.4876/bodo-linux-x64"
      sha256 "1da2f8dba37d49d770be5171a7edd8ec05794b300304a80f883095aa57a858d3"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
