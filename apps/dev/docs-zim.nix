{ lib, pkgs, ... }:
let
  package_date = "2026-10";
  package_path = "share/offline-docs";

  espZim =
    chip: hash:
    pkgs.runCommand "esp-idf-${chip}.zim"
      {
        src = pkgs.fetchzip {
          url = "https://docs.espressif.com/projects/esp-idf/en/v6.1.1/${chip}/esp-idf-en-v6.1.1.zip";
          inherit hash;
          stripRoot = false;
        };
        nativeBuildInputs = [
          pkgs.zim-tools
          pkgs.imagemagick
        ];
      }
      ''
        cp -r --no-preserve=mode $src html
        grep -rlZ 'http-equiv="refresh"' html --include='*.html' | xargs -0 rm
        magick -size 48x48 'xc:#e7352c' html/illustration.png # mandatory 48x48 icon
        zimwriterfs --welcome=index.html --illustration=illustration.png --language=eng \
          --name=esp-idf-${chip} --title="ESP-IDF ${chip}" --description="ESP-IDF v6.1.1, ${chip}" \
          --creator=Espressif --publisher=local html $out
      '';

  docs = pkgs.linkFarm "offline-docs" {
    "${package_path}/python.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_python_${package_date}.zim";
      hash = "sha256-+axyu5nAsp9X3f8caG6Dtjs1Vo013Fi2O91+9VSoMAk=";
    };
    "${package_path}/qt-qml.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_qt_${package_date}.zim";
      hash = "sha256-ljuQLIe1eAxFEA4aQX35eKY2+iPfL41AlgYUEbVRJqw=";
    };
    "${package_path}/c.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_c_${package_date}.zim";
      hash = "sha256-W1wAzYPAy/x+iSIHIa+7wVzoIhDWIimsNjmhaaM1JDE=";
    };
    "${package_path}/cpp.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_cpp_${package_date}.zim";
      hash = "sha256-7kheNVGzuPzXaQEm3f2NlqY7jIW3vYHGyzSomhoKAXk=";
    };
    "${package_path}/gcc.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_gcc_${package_date}.zim";
      hash = "sha256-mq6A/qMJjqGdEKjNz1/bqfucGOo1SqiSHiiDogIU37c=";
    };
    "${package_path}/gnu-make.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_gnu-make_${package_date}.zim";
      hash = "sha256-WCxuPh43vc7x5dW+J4mnIUumhRedZ1VjHx3uK4UTg4g=";
    };
    "${package_path}/cmake.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_cmake_${package_date}.zim";
      hash = "sha256-TmO3fGGTsw5zhjoV9tsf8v0le4zGMCiKUHxMEWSjVmc=";
    };
    "${package_path}/linux-man.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_man_${package_date}.zim";
      hash = "sha256-ifaZ1rd981iEfza9chKe6xt9n58qFsNeVQAF0EzaUaw=";
    };
    "${package_path}/bash.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_bash_${package_date}.zim";
      hash = "sha256-6kr7BN35DzE2OCnvn6JIVAXcBb0fxitGJiRf5wwkc10=";
    };
    "${package_path}/archlinux-wiki.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/other/archlinux_en_all_maxi_${package_date}.zim";
      hash = "sha256-4Mq7KZzinXpg4KZcq00+FNjmC1mV2utgspMrusBOUFs=";
    };
    "${package_path}/git.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_git_${package_date}.zim";
      hash = "sha256-n0WN8TWvcj1UJ5sKVc/+hCi09kU63u74MGNaAfY/Wmo=";
    };
    "${package_path}/docker.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_docker_${package_date}.zim";
      hash = "sha256-PezPpL2sk2wTd671hUFGNmlfjWe/dTAsbXrxMKKe52w=";
    };
    "${package_path}/opengl.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_opengl_${package_date}.zim";
      hash = "sha256-x3WOcDHMAkUKwJEv11P+lm/qcpXxojxaykq5QbFDRZ8=";
    };
    "${package_path}/rust.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_rust_${package_date}.zim";
      hash = "sha256-kDUPDPVbJhkLf9w7UvBvsmPYNdRFj3yHC+FaCmqFYCM=";
    };
    "${package_path}/go.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_go_${package_date}.zim";
      hash = "sha256-zprD+htIDkcH5T7Ku4semHZL2AbK+41WK8Ff4OBazPg=";
    };
    "${package_path}/sqlite.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/devdocs/devdocs_en_sqlite_${package_date}.zim";
      hash = "sha256-2D/aS6l6g6aNjDac8bLzGFodJoPlrN7Keb42XfaQ9Tg=";
    };
    "${package_path}/reverse-engineering.zim" = pkgs.fetchurl {
      url = "https://download.kiwix.org/zim/stack_exchange/reverseengineering.stackexchange.com_en_all_${package_date}.zim";
      hash = "sha256-Cw6fBugAYDIXr2Mvhl8QYuyuSn9M5FN0WcoyViPFi0E=";
    };

    "${package_path}/esp32.zim" = espZim "esp32" "sha256-dZ21KzJgmXm7yZeiBCaOREsLvWxFcmGHnmPqmNFgvW0=";
    "${package_path}/esp32c5.zim" =
      espZim "esp32c5" "sha256-KClBHlkCSJHdmW9dhl7suS8fv/OqENwccCDencyYebU=";
    "${package_path}/esp32c6.zim" =
      espZim "esp32c6" "sha256-D6gvND9CHmCgLRDoFcx0eRCFgHC9poi2z0Bfgf1gk70=";

    "${package_path}/freertos-book.pdf" = pkgs.fetchurl {
      url = "https://github.com/FreeRTOS/FreeRTOS-Kernel-Book/releases/download/V1.1.0/Mastering-the-FreeRTOS-Real-Time-Kernel.v1.1.0.pdf";
      hash = "sha256-V3/0jNwCyLsbU4/bN72QvQth78YBfQTxPUf6DRBteLg=";
    };
    "${package_path}/freertos-reference.pdf" = pkgs.fetchurl {
      url = "https://www.freertos.org/media/2018/FreeRTOS_Reference_Manual_V10.0.0.pdf";
      hash = "sha256-qnL3QZTEhmlejsb2Z4M6ijAfI4jWeFrWJpXHv+zYqGs=";
    };
    "${package_path}/jlink.pdf" = pkgs.fetchurl {
      url = "https://web.archive.org/web/20261116141145id_/https://www.segger.com/downloads/jlink/UM08001_JLink.pdf";
      hash = "sha256-eFvXf9J6EMX+XfWzeYgQ9QCC6HkvMp1znNGIch1GbOQ=";
    };
    "${package_path}/arm-aapcs32.pdf" = pkgs.fetchurl {
      url = "https://github.com/ARM-software/abi-aa/releases/download/2026Q3/aapcs32.pdf";
      hash = "sha256-J/LTa3bdBHcq2s3c9DR1kxWiybOPsi61USPUY2blQv8=";
    };
    "${package_path}/arm-aapcs64.pdf" = pkgs.fetchurl {
      url = "https://github.com/ARM-software/abi-aa/releases/download/2026Q3/aapcs64.pdf";
      hash = "sha256-soS9ApWodBrg28VNaXEq9FAI3kK8+L2EiCZSY35GQAQ=";
    };
    "${package_path}/riscv-isa.pdf" = pkgs.fetchurl {
      url = "https://github.com/riscv/riscv-isa-manual/releases/download/riscv-isa-release-dcc31ea-2026-12-11/riscv-spec.pdf";
      hash = "sha256-eEEgNcPStbvvdS5tS4OmvHFp3XYXHAdY59ZWZV1E3q8=";
    };
    "${package_path}/devicetree-specification.pdf" = pkgs.fetchurl {
      url = "https://github.com/devicetree-org/devicetree-specification/releases/download/v0.4/devicetree-specification-v0.4.pdf";
      hash = "sha256-wUHdeK8Jcf/+0ZQz+Er1vqtqoFjP/y4zB2gFzvn5LgI=";
    };
  };
  library = pkgs.runCommand "kiwix-library.xml" { nativeBuildInputs = [ pkgs.kiwix-tools ]; } ''
    for zim in ${docs}/${package_path}/*.zim; do
      kiwix-manage $out add $zim
    done
  '';
in
{
  environment.systemPackages = [ docs ];

  services.kiwix-serve = {
    enable = true;
    openFirewall = lib.mkDefault true;
    libraryPath = library;
    port = lib.mkDefault 8090;
  };

  environment.pathsToLink = [ "/${package_path}" ];
}
