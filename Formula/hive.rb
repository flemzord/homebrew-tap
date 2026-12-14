# frozen_string_literal: true

class Hive < Formula
  # GitHub CLI handles authentication and redirects for private release assets.
  class PrivateRelease < AbstractFileDownloadStrategy
    def fetch(timeout: nil)
      DownloadLock.new(temporary_path).with_lock do
        unless cached_location.exist?
          temporary_path.dirname.mkpath
          gh = which("gh", ORIGINAL_PATHS)
          odie "Install GitHub CLI with brew install gh before installing Hive." unless gh

          # Unattended installs may use Homebrew's GitHub authentication.
          # Interactive installs use the user's existing gh login.
          env = {}
          token = Homebrew::EnvConfig.github_api_token
          env["GH_TOKEN"] = token if token
          system_command! gh, args: [
            "release", "download", "v#{version}", "--repo", "flemzord/hive",
            "--pattern", File.basename(url), "--output", temporary_path.to_s, "--clobber"
          ], timeout: timeout, env: env, secrets: env.values
          temporary_path.rename(cached_location)
        end
        create_symlink_to_cached_download(cached_location)
      end
    rescue ErrorDuringExecution
      odie "Install GitHub CLI, run gh auth login, and check access with gh repo view flemzord/hive."
    end
  end

  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz", using: PrivateRelease
      sha256 "0c87964a170fe2af75c53e798ae8d096a4d616ad1f2680e0c6cf16abe7569b5a"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz", using: PrivateRelease
      sha256 "19c64eff3e05c76fafa83c1ec2e0d54ade72a030da7b147f1053342ceb7f0980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz", using: PrivateRelease
      sha256 "4ab92df4913e6c3fa3028db2a7c143d7348ab5a988bcfb1f86c0abc1584f17f1"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz", using: PrivateRelease
      sha256 "6f5840161fb9e1f9247c4d780ab7d507790fd217e03f8698c685fc0cfca34d62"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_equal "hive #{version}", shell_output("#{bin}/hive --version").strip
  end
end
