# typed: strict
# frozen_string_literal: true

# The Homebrew formula for ciphermend. Written by ciphermend's release workflow from
# release/ciphermend.rb.in in ciphermend/ciphermend: change it there, not here.
class Ciphermend < Formula
  desc "Find the cryptography you run, see what is at risk, and fix it"
  homepage "https://ciphermend.com"

  # macOS: one universal binary, for Apple silicon and Intel.
  url "https://downloads.ciphermend.com/v0.1.0/ciphermend-v0.1.0-universal-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "e3629c9c3754e6547766d39c64f85eee6779f23ee6a04ae504ab476c158acaa4"
  license :cannot_represent

  # Linux: static binaries, which need nothing from the system.
  on_linux do
    on_intel do
      url "https://downloads.ciphermend.com/v0.1.0/ciphermend-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "103d183e7ace3a64eac665396e5227ff1ac30203d6fc3661c3c8135d4a34d0c6"
    end
    on_arm do
      url "https://downloads.ciphermend.com/v0.1.0/ciphermend-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "14c031d8d0cb8ed3ffead0f82e78be6080e5f734e810690d7ccaeb8637db25ba"
    end
  end

  def install
    bin.install "ciphermend"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  def caveats
    <<~EOS
      Without a license, ciphermend takes inventory of this machine:
        ciphermend scan
      A license adds findings and what to do, network targets, domains and uploads:
        ciphermend license install FILE
      ciphermend is proprietary software; its terms are in
        #{doc}/LICENSE
    EOS
  end

  test do
    assert_match "ciphermend #{version}", shell_output("#{bin}/ciphermend --version")
    # No license in the test's home directory: `license show` says so with exit 3.
    assert_match "Not licensed", shell_output("#{bin}/ciphermend license show", 3)
  end
end
