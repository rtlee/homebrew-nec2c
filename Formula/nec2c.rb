class Nec2c < Formula
  desc "Translation of the NEC2 FORTRAN source code to the C language"
  homepage "https://github.com/KJ7LNW/nec2c"
  url "https://github.com/KJ7LNW/nec2c/archive/refs/tags/v1.3.3.tar.gz"
  sha256 "73cb820c2d00abb97e5d43819a12ebc49729df639557e911fb65df0c094d9231"
  license "GPL-3.0-or-later"

  depends_on "autoconf" => :build
  depends_on "automake" => :build

  deny_network_access!

  def install
    system "autoreconf", "--force", "--install", "--verbose"
    system "./configure", *std_configure_args
    system "make", "install"
  end

  test do
    (testpath/"dipole.nec").write <<~EOF
      CM Half-wave dipole for 146 MHz (2m band) in free space
      CE
      GW 1 21 0.0 -0.485 0.0 0.0 0.485 0.0 0.001
      GE 0
      EX 0 1 11 0 1.0 0.0
      FR 0 21 0 0 140.0 0.6
      RP 0 37 73 1000 0.0 0.0 5.0 5.0
      EN
    EOF

    cmd = "#{bin}/nec2c -i dipole.nec -o dipole.out"
    system cmd
    data = (testpath/"dipole.out").readlines
    assert_match(/^\s*TOTAL RUN TIME.*\z/, data.last)
  end
end
