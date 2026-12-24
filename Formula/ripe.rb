class Ripe < Formula
  desc "See and update every outdated app on your Mac"
  homepage "https://github.com/imrajyavardhan12/ripe"
  url "https://github.com/imrajyavardhan12/ripe/releases/download/v0.5.0/ripe-0.5.0-universal-macos.tar.gz"
  version "0.5.0"
  sha256 "1d54d7fd91295e36c6a5cfa9c1342c4521efbcb90d11aee4101970e44a3a6b86"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "ripe"
    generate_completions_from_executable(bin/"ripe", "--generate-completion-script")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripe --version")
    # Runs discovery and the whole pipeline without touching the network: no app matches,
    # so no source has work, and the catalog is off.
    ENV["RIPE_CATALOG_URL"] = "none"
    ENV["RIPE_CACHE_DIR"] = testpath/"cache"
    assert_match "No app named", shell_output("#{bin}/ripe why homebrew-formula-test 2>&1", 1)
  end
end
