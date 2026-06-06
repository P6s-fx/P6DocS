# P6DCS — Word Template Filler

**P6DCS** is a lightweight, 100% client-side Word document template filler. It allows you to take any `.docx` file with placeholders (like `{name}` or `[company_address]`), fill them through a clean web interface, and download the populated document instantly.

## 🚀 Features

- **100% Private:** No files are uploaded to any server. All processing (parsing and rendering) happens locally in your browser.
- **Smart Detection:** Automatically detects both `{curly_braces}` and `[square_brackets]` placeholders.
- **Formatting Support:** Apply **Bold**, *Italic*, or __Underline__ styles to individual field values directly from the UI.
- **Company Presets:** Pre-fill common information (like company name, address, etc.) by editing the `COMPANY_INFO` block in `index.html`.
- **Template Library:** Load a folder of templates to quickly switch between different documents.
- **Zero Install:** Runs in any modern web browser.

## 🛠️ How to Use

### 1. Launch the Application
- **Windows:** Double-click `Start DocFill.bat`. This will start a tiny local web server and open the app in your default browser.
- **Other OS / Manual:** Simply open `index.html` in your browser. (Note: The "Template Library" auto-detection works best when served via a local web server).

### 2. Prepare your Template
Add placeholders to your Word document using either:
- `{placeholder_name}`
- `[PLACEHOLDER NAME]`

### 3. Fill and Generate
1. Drop your `.docx` file into the upload zone or select one from your library.
2. Fill in the detected fields in the form.
3. Click **Generate & Download** to get your populated `.docx` file.

## 📦 Technical Details

P6DCS is built with:
- **[docxtemplater](https://docxtemplater.com/):** For template manipulation.
- **[PizZip](https://github.com/stuk/pizzip):** For handling zip/docx files.
- **[FileSaver.js](https://github.com/eligrey/FileSaver.js/):** For client-side file downloads.
- **[Tailwind CSS](https://tailwindcss.com/):** For the modern, responsive UI.

## 📝 License

© 2023 P6s. All rights reserved.
