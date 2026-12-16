class Esorex < Formula
  desc "Execution Tool for European Southern Observatory pipelines"
  homepage "https://www.eso.org/sci/software/cpl/"
  url "https://ftp.eso.org/pub/dfs/pipelines/libraries/esorex/esorex-3.14.1.tar.gz"
  sha256 "d5ffd9d21a0c1804659a3633a4589d5e143979ee1e1f4aa856f2c08047ad5046"
  license "GPL-2.0-or-later"

  livecheck do
    url "https://ftp.eso.org/pub/dfs/pipelines/libraries/esorex/"
    regex(/href=.*?esorex[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end

  bottle do
    root_url "https://github.com/eso/homebrew-pipelines/releases/download/esorex-3.14.1"
    sha256 arm64_golden_gate: "3728c4d2e86af42901b9045b5f755d6b91a69c1024b6faa6f7929de6e4004ce0"
    sha256 arm64_tahoe:       "af07716a6f5305742216525cd5351b02ea08694c21dbb471af4bef6c277ea5a3"
    sha256 arm64_sequoia:     "9946895c3c69b74e293ffd34d0205b35989ab42aac77bec9b1d8920127fc7a4f"
    sha256 x86_64_linux:      "f84716abcba40de071b4403363809dbd10a326d556b1e52ca52ad88f26a99be3"
  end

  depends_on "cpl@7.4"
  depends_on "gsl"
  depends_on "libcext"
  depends_on "libffi"

  def install
    system "./configure", "--disable-debug",
                          "--disable-dependency-tracking",
                          "--disable-silent-rules",
                          "--prefix=#{prefix}",
                          "--with-cpl=#{Formula["cpl@7.4"].prefix}",
                          "--with-gsl=#{Formula["gsl"].prefix}",
                          "--with-libffi=#{Formula["libffi"].prefix}",
                          "--with-included-ltdl"
    system "make", "install"
    inreplace prefix/"etc/esorex.rc", prefix/"lib/esopipes-plugins", HOMEBREW_PREFIX/"lib/esopipes-plugins"
  end

  test do
    assert_match "ESO Recipe Execution Tool, version #{version}", shell_output("#{bin}/esorex --version")
  end
end
