class Fugu < Formula
  desc "OpenBSD-style daemon utilities for Perl"
  homepage "https://lib.fugubsd.org/"
  url "https://github.com/FuguBSD/Fugu/releases/download/v0.5.7/Fugu-0.5.7.tar.gz"
  sha256 "52f999c148fdc610514b7ad81b3318f617b4bbc9ce9799d7bcafc857be8c08a0"
  license "ISC"

  depends_on "perl"

  def install
    ENV.prepend_create_path "PERL5LIB", libexec/"lib/perl5"

    system "perl", "Makefile.PL", "INSTALL_BASE=#{libexec}"
    system "make", "install"
  end

  test do
    system Formula["perl"].opt_bin/"perl", "-I#{libexec}/lib/perl5", "-MFugu::Daemon", "-e", "1"
  end
end
