# frozen_string_literal: true

class Hive < Formula
  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz"
      sha256 "6869304fdf6f400ca19bb52195d713c02b08ef87dd5de39b0af99229e0bfc61a"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz"
      sha256 "8c637233808fa53a36a5c5f181d7f5f2f482350c6a808e3aaf91cf6bbec25bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz"
      sha256 "84ce3bd3cdb1957f8610b7e28351d66bbba8beb45dc1981dfea48347c85fa8e0"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz"
      sha256 "d9e3698c0a67246df97ef295795c7d59900529d179730cdefaae5681206937bf"
    end
  end

  def install
    bin.install "hive"
    prefix.install "LICENSE", "THIRD-PARTY-NOTICES.txt", "Inter-LICENSE.txt"
  end

  test do
    assert_equal "hive #{version}", shell_output("#{bin}/hive --version").strip
  end
end
