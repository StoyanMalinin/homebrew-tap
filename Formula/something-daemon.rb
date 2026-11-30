class SomethingDaemon < Formula
  desc "Fuzzy file search daemon backed by a live in-memory index"
  homepage "https://github.com/StoyanMalinin/something"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/StoyanMalinin/something.git", branch: "master"
    depends_on "zig" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-aarch64-macos.tar.gz"
      sha256 "7fc9c278897fb108b0369a86c437d63fc7a1aa4d2e76d2e6f71342d5ebeb4574"
    end
    on_intel do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-x86_64-macos.tar.gz"
      sha256 "e93ae88a7a4bd6f17da79643bbf686469e2265a2b6c2f09d0fb8c74f80c9c013"
    end
  end

  def install
    if build.head?
      ENV["ZIG_GLOBAL_CACHE_DIR"] = buildpath/".zig-global-cache"
      system "zig", "build", "daemon", "-Doptimize=ReleaseFast",
             "--cache-dir", buildpath/".zig-cache",
             "--prefix", prefix
    else
      bin.install "something-daemon"
    end
  end

  service do
    run [opt_bin/"something-daemon"]
    keep_alive true
    log_path var/"log/something-daemon.log"
    error_log_path var/"log/something-daemon.log"
  end

  test do
    assert_predicate bin/"something-daemon", :executable?
  end
end
