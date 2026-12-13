# frozen_string_literal: true

# macpilot: drive and verify macOS apps through accessibility, in the background.
class Macpilot < Formula
  desc "Drive and verify macOS apps through accessibility, in the background"
  homepage "https://github.com/tfoutrein/macpilot-releases"
  url "https://github.com/tfoutrein/macpilot-releases/releases/download/v1.1.1/macpilot-1.1.1-universal.tar.gz"
  sha256 "fea897e25e27b6eb205dc118c7d3b4629fd47d478b3cfcab9f650dedb500bbc7"
  license :cannot_represent # macpilot binary license, see the releases repository

  depends_on macos: :sonoma

  def install
    bin.install "macpilot"
  end

  def caveats
    <<~EOS
      macpilot needs Accessibility and Screen Recording. Run:
        macpilot doctor                     # which app macOS checks, and what is missing
        macpilot setup-permissions --guide  # opens the right System Settings panes
    EOS
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/macpilot --version")
    assert_match "name: macpilot", shell_output("#{bin}/macpilot skills get")
  end
end
