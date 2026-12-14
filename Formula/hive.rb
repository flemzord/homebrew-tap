# frozen_string_literal: true

class Hive < Formula
  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz"
      sha256 "9b55749bad0e59b3f33b8b809392cd5339f4c073e1b9029b558c051d8b2b3676"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz"
      sha256 "beaf982d8bb69f639a7450eed03ecc154bd438e46c9e0d225cdcc6757bf79aba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz"
      sha256 "92460a700bcc1f1fd9e150866840390a28926d88578e97ffb137172dff2a4d29"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz"
      sha256 "f68318c7b62b297a2b5ebe0e6be980078f99e9a4f804673027c14a96f919700f"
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
