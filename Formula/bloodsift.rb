# typed: strict
# frozen_string_literal: true

# Native builds from the Bloodsift release.
class Bloodsift < Formula
  desc "Review local Claude Code transcripts for refusals and omissions"
  homepage "https://github.com/jwmoss/bloodsift"
  version "1.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jwmoss/bloodsift/releases/download/v1.0.0/bloodsift-macos-arm64.tar.gz"
      sha256 "950c339effcd427c8d9420c2c8517d9729de9da6fac20a6e700b753e6bc42e05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jwmoss/bloodsift/releases/download/v1.0.0/bloodsift-linux-arm64.tar.gz"
      sha256 "f6e3937bda415dd773837abcbcd102fa2b9108842b2cafc560e950ac0bd9af43"
    end

    on_intel do
      url "https://github.com/jwmoss/bloodsift/releases/download/v1.0.0/bloodsift-linux-x86_64.tar.gz"
      sha256 "29ded34b731dc29312ea1f0b17192f6c88ace2eb17642c10a3c614a7b34e0a93"
    end
  end

  def install
    bin.install "bloodsift"
  end

  test do
    assert_equal "bloodsift #{version}", shell_output("#{bin}/bloodsift --version").strip
    (testpath/"logs").mkpath
    system bin/"bloodsift", "--root", testpath/"logs"
    assert_path_exists testpath/"bloodsift-report/report.json"
  end
end
