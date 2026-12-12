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
  sha256 "c65b0fc090d91763a1863049689a1a53affd82639557358c49c1215369f0fc1f"
  license :cannot_represent

  # Linux: static binaries, which need nothing from the system.
  on_linux do
    on_intel do
      url "https://downloads.ciphermend.com/v0.1.0/ciphermend-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a1ed3b58ae66a04aef922265f8ebd60ce96c50bbc48e3ac4c7841c2dbc5c07f"
    end
    on_arm do
      url "https://downloads.ciphermend.com/v0.1.0/ciphermend-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "839ab38b28841c01937b58f193f8e8dd1946b4948255aad3e206cf7f398dda69"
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
