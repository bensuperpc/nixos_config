{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    languagetool
    # logseq # electron-39 EOL

    # PDF, ebooks, publishing, diagrams and OCR
    pdfarranger
    qpdf
    poppler-utils
    img2pdf
    typst
    calibre
    kiwix
    drawio
    scribus
    ocrmypdf
    tesseract
    xournalpp
  ];
}
