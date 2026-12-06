# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1206.4796/bodo-darwin-arm64"
  version "2026.1206.4796"
  sha256 "54af8b88f5825987530c7da06d29c1ff2968b808ed2561cfc980b64a5ee3941b"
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
      url "https://cli.bodo-app.com/v/2026.1206.4796/bodo-linux-arm64"
      sha256 "ade60812c75589a187fb8525dba3836256536d9ec28aaba3456dcb2dd5f9543a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1206.4796/bodo-linux-x64"
      sha256 "93fe6f9b6c6efef585eed5f649c9872a2b5814938a4c0f80a87f4ee489d101f0"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
