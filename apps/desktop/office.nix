{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Suite and dictionaries
    libreoffice-qt
    hyphenDicts.fr-fr
    hyphenDicts.en-us
    hyphenDicts.en-gb
    hunspell
    hunspellDicts.fr-any
    hunspellDicts.en_GB-large
    hunspellDicts.en_US-large
    languagetool
    # logseq # electron-39 EOL

    # PDF, ebooks, publishing and OCR
    pdfarranger
    qpdf
    poppler-utils
    img2pdf
    typst
    calibre
    scribus
    ocrmypdf
    tesseract
    xournalpp
  ];
}
