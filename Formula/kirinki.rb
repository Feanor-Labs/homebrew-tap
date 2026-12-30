class Kirinki < Formula
  desc "Portable C++20/ARM64 NEON speech recognition runtime and CLI (Kirinki-Global & Kirinki-110M)"
  homepage "https://github.com/Feanor-Labs/kirinki"
  url "https://github.com/Feanor-Labs/kirinki/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "14c284d2f6fa5234bf74785d96a87c199baad5a6185b6bc066b2123501540ffe"
  license "Apache-2.0"
  head "https://github.com/Feanor-Labs/kirinki.git", branch: "main"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", "cpp", "-B", "build",
           "-DKIRINKI_BUILD_SHARED=ON",
           "-DKIRINKI_BUILD_CLI=ON",
           "-DKIRINKI_BUILD_TESTS=OFF",
           "-DKIRINKI_ENABLE_WERROR=OFF",
           *std_cmake_args
    system "cmake", "--build", "build"

    bin.install "build/kirinki_cli"
    lib.install "build/libkirinki.a"
    lib.install Dir["build/libkirinki*.dylib", "build/libkirinki.so*"]
    include.install "cpp/include/kirinki.h", "cpp/include/kbin_format.h"
  end

  def caveats
    <<~EOS
      Download a portable .kbin model bundle from Hugging Face to transcribe audio:
        # Kirinki-Global (133 MB ZIP, 12 languages, Apache-2.0)
        curl -L -o kirinki-global-v1.zip \\
          https://huggingface.co/FeanorLabs/Kirinki-Global/resolve/main/portable/kirinki-global-v1.zip
        unzip kirinki-global-v1.zip
        kirinki_cli --model global --kbin kirinki-global-v1.kbin --wav sample.wav --mode clean

        # Kirinki-110M v2 + Edit-14M (75.8 MB ZIP, English)
        curl -L -o kirinki-110m-v2.zip \\
          https://huggingface.co/FeanorLabs/Kirinki-110M/resolve/main/portable/kirinki-110m-v2-719d142a0191ac46.zip
        unzip kirinki-110m-v2.zip
        kirinki_cli --model 110m --kbin kirinki-110m-v2.kbin --wav sample.wav --mode clean

      For Apple Neural Engine Core ML acceleration in Python, install:
        pip install "kirinki[coreml]"
    EOS
  end

  test do
    assert_match "kirinki", shell_output("#{bin}/kirinki_cli --isa").downcase
    out = shell_output("#{bin}/kirinki_cli --model itn --text 'meet at eight thirty on v four point two'")
    assert_match "8:30", out
    assert_match "v4.2", out
  end
end
