# Written by apps/cli/scripts/homebrew.ts on every arclip release; edits here are overwritten.
class Arclip < Formula
  desc "Build AR scenes with the AI agent you already use"
  homepage "https://arclip.design/cli"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://cdn-aws.arclip.app/libs/cli/0.1.10/arclip-0.1.10-darwin-arm64.tar.gz"
      sha256 "b069f3b835bebd5f68b111ea0b996f8dc42eb6285372d05bfb766e585314815a"
    end
    on_intel do
      url "https://cdn-aws.arclip.app/libs/cli/0.1.10/arclip-0.1.10-darwin-x64.tar.gz"
      sha256 "56a9990d01613c523e82047f93626aa5f14c3113e8f9e2bb69ecc682b9d41de4"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn-aws.arclip.app/libs/cli/0.1.10/arclip-0.1.10-linux-arm64.tar.gz"
      sha256 "98aa7e076e74dbb0d13f63a42049322d3e4366c3b8470372ad18845553d317d2"
    end
    on_intel do
      url "https://cdn-aws.arclip.app/libs/cli/0.1.10/arclip-0.1.10-linux-x64.tar.gz"
      sha256 "976d961728c252896ad17e8088ab30e9bb59f1eefc72a6237e86f28226ec3a16"
    end
  end

  def install
    bin.install "arclip"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arclip --version")
  end
end
