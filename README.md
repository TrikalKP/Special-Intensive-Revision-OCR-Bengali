# Special-Intensive-Revision-OCR-Bengali
The Electoral Rolls of 2002 are not searchable. This script, thanks to Google Gemini, Tesseract, ocrmypdf and a little bit from my end, make searching easy. Works only for West Bengal SIR and other bengali+english language documents. 

# What do I need to use it?
You would need to use Linux to use this script. The script also uses tesseract and ocrmypdf, so install them to your system.

I am using antiX Linux and have used the following commands to install the necessary tools:

```
sudo apt install ocrmypdf tesseract-ocr-ben tesseract-ocr-script-beng tesseract-ocr-eng
```

# How to use
1. Put all your pdfs containing the electoral rolls in one folder. (Suggestion: Name the pdf files well)
2. Download the zip file (see top right corner) and unzip it.
3. Copy `batch_ocr.sh` in the same folder as your pdfs.
4. Open a terminal window in the folder
5. Make the script executable using `chmod +x batch_ocr.sh`
6. Run the script using `./batch_ocr.sh`
7. Wait

__Note:__ The file size of the searchable pdfs will be large.
