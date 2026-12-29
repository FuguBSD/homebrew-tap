class Fugu < Formula
  desc "OpenBSD-style daemon utilities for Perl"
  homepage "https://lib.fugubsd.org/"
  url "https://github.com/FuguBSD/Fugu/releases/download/v0.5.8/Fugu-0.5.8.tar.gz"
  sha256 "893e207daef0dc51be5fe2bf20b048dd3ca8cb5619bfd95792e85c8aedc7dae6"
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
