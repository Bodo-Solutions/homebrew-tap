# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1230.4857/bodo-darwin-arm64"
  version "2026.1230.4857"
  sha256 "b1712825532fd4d3dfa9cdd317c805dbc14a9803636e53e854691db7e0431801"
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
      url "https://cli.bodo-app.com/v/2026.1230.4857/bodo-linux-arm64"
      sha256 "0f7609f3ff2c1fe1d464a2c8962919292d35fdb0e6c5a102ffe4b469c243836a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1230.4857/bodo-linux-x64"
      sha256 "4e2effe87ba1c78d9522fb3138b52162fd0403c277757a4586e5a4837df03df1"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
