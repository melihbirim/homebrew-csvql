class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.2.0/csvql-macos-aarch64.tar.gz"
      sha256 "97a54bf2831ce1b2b82280ca985f545a6e060a3bcd05f7a78e2a21f55dc8a969"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.2.0/csvql-macos-x86_64.tar.gz"
      sha256 "d91b24bc2ccb599e37485fce178c44a9e642c49c0008e79b5adcb72891a33ead"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.2.0/csvql-linux-x86_64.tar.gz"
      sha256 "6a1aa63c701cde8820a7437e7346295a4f792054c827e4d99aac7f09c2c3a9a8"
    end
  end

  def install
    bin.install Dir["csvql-*"].first => "csvql"
  end

  test do
    (testpath/"test.csv").write("name,age\nAlice,30\nBob,25\n")
    output = shell_output("#{bin}/csvql \"SELECT name FROM 'test.csv' WHERE age > 26\"")
    assert_match "Alice", output
  end
end
