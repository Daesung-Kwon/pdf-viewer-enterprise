# 📄 PDF VIEWER ENTERPRISE

> Enterprise-grade web-based PDF viewer with 8 controllable options

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PDF.js](https://img.shields.io/badge/PDF.js-3.11-blue.svg)](https://mozilla.github.io/pdf.js/)
[![Java](https://img.shields.io/badge/Java-1.6%2B-orange.svg)](https://www.oracle.com/java/)
[![Vanilla JS](https://img.shields.io/badge/JavaScript-Vanilla-yellow.svg)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)

[English](#english) | [한국어](README.ko.md)

---

## <a name="english"></a>✨ Features

- **8 Controllable Options**: Thumbnail, Navigation, Zoom, Rotate, Title, Print, Download, Fit-to-width
- **Two Opening Methods**: Modal Popup / New Window
- **Instant Page Navigation**: Jump to page instantly without scroll animation
- **High Performance**: Supports 500+ pages large PDF files
- **Thumbnail Panel**: 220px high-resolution preview
- **Offline Support**: Works without CDN, fully independent
- **Legacy System Support**: JSP (Java 1.6+) fully supported
- **Security Features**: Right-click prevention, download control, copy protection
- **CMap Support**: Perfect rendering for Korean, Chinese, Japanese fonts
- **File Upload**: Drag & drop PDF upload with IndexedDB storage (10MB+ support)
- **Large File Support**: IndexedDB integration for handling large PDF files

---

## 🚀 Quick Start

### HTML Version (Testing)

```bash
# 1. Clone repository
git clone https://github.com/YOUR_USERNAME/pdf-viewer-enterprise.git
cd pdf-viewer-enterprise

# 2. Start local server
python3 -m http.server 8000

# 3. Open demo page
open http://localhost:8000/examples/html/demo-enterprise.html

# Features:
# - Drag & drop PDF upload
# - All 8 configurable options
# - Modal popup / New window modes
# - File upload with IndexedDB (10MB+ support)
```

### JSP Version (Production)

```bash
# Deploy to Tomcat
cp dist/pdf-viewer-enterprise-v3-final.war $TOMCAT_HOME/webapps/

# Access
http://localhost:8080/pdf-viewer-enterprise-v3-final/

# See dist/README.md for detailed deployment guide
```

---

## 📁 Project Structure

```
pdf-viewer-enterprise/
├── README.md              # Project overview (English)
├── README.ko.md           # 한국어 README
├── LICENSE                # MIT License
├── CHANGELOG.md           # Version history
├── CONTRIBUTING.md        # Contribution guide
│
├── src/                   # Source code
│   ├── viewer/            # HTML viewers
│   ├── jsp/               # JSP version
│   ├── css/               # Stylesheets
│   ├── js/                # JavaScript
│   └── lib/               # PDF.js library + CMap
│
├── examples/              # Examples and demos
│   ├── html/
│   │   └── demo-enterprise.html    # Main demo page
│   └── jsp/               # JSP examples
│
├── docs/                  # Documentation
│   ├── en/                # English docs
│   ├── ko/                # Korean docs
│   └── images/            # Screenshots
│
├── dist/                  # Build artifacts
│   └── *.war              # Tomcat deployment files
│
└── scripts/               # Utility scripts
```

---

## 📖 Usage Example

### JavaScript (Legacy System Integration)

```javascript
// Full feature viewer
function openPdf(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=true" +
              "&allowPrint=true" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=1400,height=900");
}

// Read-only minimal UI
function openPdfMinimal(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=false" +
              "&allowPrint=false" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=1000,height=800");
}
```

---

## 🔧 Configuration Options

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `pdfPath` | String | required | PDF file path on server |
| `pdfName` | String | filename | Display name |
| `showThumbnail` | Boolean | true | Show thumbnail panel |
| `showNavigation` | Boolean | true | Show page navigation |
| `showZoom` | Boolean | true | Show zoom buttons |
| `showRotate` | Boolean | true | Show rotate buttons |
| `showTitle` | Boolean | true | Show title in header |
| `allowPrint` | Boolean | true | Allow printing |
| `allowDownload` | Boolean | false | Allow download |
| `fitToWidth` | Boolean | true | Auto fit to width on open |

---

## 📚 Documentation

- **JSP Implementation**: [한국어](docs/ko/JSP_IMPLEMENTATION.md) | [English](docs/en/installation.md)
- **Deployment Guide**: [dist/README.md](dist/README.md)
- **Changelog**: [CHANGELOG.md](CHANGELOG.md)
- **Contributing**: [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 🎯 Demo

Try the live demo:

```
http://localhost:8000/examples/html/demo-enterprise.html
```

All features:
- 8 configurable options
- Modal popup / New window modes
- Instant page navigation
- Thumbnail panel
- Full control over UI
- **File upload** (Drag & drop, IndexedDB storage)
- **Large file support** (10MB+ PDFs)

---

## 🎯 Why This Project?

Replace commercial PDF viewer solutions with a **completely free open-source** alternative.

**Advantages over commercial solutions:**

| Item | Commercial | PDF VIEWER ENTERPRISE |
|------|------------|----------------------|
| **Cost** | 💰 Paid (License) | ✅ Free (MIT) |
| **Customization** | ⚠️ Limited | ✅ Full Freedom |
| **Source Access** | ❌ No | ✅ Complete |
| **Offline Support** | ⚠️ Extra | ✅ Built-in |
| **Legacy Support** | ⚠️ Limited | ✅ JSP 1.6+ |
| **Large PDFs** | ✅ Yes | ✅ 500+ pages |

---

## 🌟 Key Features

### 1. Instant Page Navigation
- Thumbnail click → instant jump (`behavior: 'auto'`)
- Page navigation buttons → instant jump
- Fast response without smooth scroll effects

### 2. Two Opening Methods
- **Modal Popup**: Display over current page, no popup blocker
- **New Window**: Browser new window, multiple PDFs simultaneously

### 3. High Performance Optimization
- Lazy Loading (current page ± 2 pages rendered)
- Intersection Observer (efficient scroll detection)
- Web Worker (PDF parsing in background)
- Canvas optimization (`alpha: false`, `willReadFrequently: false`)

### 4. Security Features
- Right-click prevention (`contextmenu` event blocked)
- Text selection prevention (`user-select: none`)
- Drag prevention (`ondragstart` blocked)
- Keyboard shortcut blocking (Ctrl+C, Ctrl+S, etc.)
- Download option control

---

## 🔄 Browser Support

- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ IE 11 (Limited)

---

## 🛠️ Technology Stack

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **PDF Rendering**: PDF.js v3.11 (Mozilla)
- **Backend**: JSP 2.0+ (Java 1.6+)
- **Server**: Tomcat 7.0+

---

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- [PDF.js](https://mozilla.github.io/pdf.js/) - Mozilla's PDF rendering library
- [CMap](https://github.com/adobe-type-tools/cmap-resources) - Adobe's character maps

---

## 📧 Contact

- Issues: [GitHub Issues](https://github.com/YOUR_USERNAME/pdf-viewer-enterprise/issues)
- Email: your.email@example.com

---

## ⭐ Star History

If you find this project helpful, please consider giving it a star!

---

**Made with ❤️ for the open-source community**
