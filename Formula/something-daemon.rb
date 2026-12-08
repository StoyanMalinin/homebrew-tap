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
      sha256 "7f38dd380b2c73886d153f2130e814991e38b1c2404f14e2bd15a07746184201"
    end
    on_intel do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-x86_64-macos.tar.gz"
      sha256 "03d84f908b73e1f12af3576b34d52bbc6dfe99a68c2a0eb11cd005e631597742"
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
