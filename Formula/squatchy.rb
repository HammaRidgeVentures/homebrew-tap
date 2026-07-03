class Squatchy < Formula
  desc "Pacific Northwest scene in ASCII art, in the spirit of asciiquarium"
  homepage "https://github.com/HammaRidgeVentures/squatchy"
  url "https://github.com/HammaRidgeVentures/squatchy/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ec7077673ca3c9830444bc1740c93cd493974c574e4286f94098901def8d29c2"
  license "MIT"

  def install
    bin.install "squatchy"
  end

  test do
    assert_predicate bin/"squatchy", :executable?
  end
end
