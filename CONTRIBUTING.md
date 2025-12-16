# Contributing to PDF VIEWER ENTERPRISE

First off, thank you for considering contributing to PDF VIEWER ENTERPRISE! 🎉

## 🌟 How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates.

**When reporting a bug, please include:**
- PDF.js version
- Browser and version
- Operating system
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots (if applicable)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues.

**When suggesting an enhancement, please include:**
- Clear description of the feature
- Why this feature would be useful
- Possible implementation approach
- Examples from other projects (if applicable)

### Pull Requests

1. Fork the repository
2. Create a new branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test thoroughly
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to your branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## 📋 Development Guidelines

### Code Style

- Use **2 spaces** for indentation (HTML/CSS/JS)
- Use **4 spaces** for JSP/Java
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused

### JavaScript

```javascript
// Good
function renderPage(pageNum) {
    if (pageNum < 1 || pageNum > totalPages) return;
    // ... implementation
}

// Bad
function r(p) {
    // ... unclear code
}
```

### CSS

```css
/* Good - organized by sections */
/* Header */
#header {
    position: fixed;
    /* ... */
}

/* Toolbar */
#toolbar {
    display: flex;
    /* ... */
}
```

### Commit Messages

Follow conventional commits:

```
feat: add search functionality
fix: resolve thumbnail rendering issue
docs: update README with new examples
style: format code with prettier
refactor: simplify goToPage function
test: add unit tests for zoom
chore: update dependencies
```

## 🧪 Testing

Before submitting a PR, please test:

1. **HTML Version**
   - Open `test_enterprise.html`
   - Test all 8 options
   - Test modal popup mode
   - Test new window mode
   - Test with large PDFs (100+ pages)

2. **JSP Version**
   - Deploy to Tomcat
   - Test session authentication
   - Test all parameters
   - Test download/print features

3. **Browser Compatibility**
   - Chrome (latest)
   - Firefox (latest)
   - Safari (latest)
   - Edge (latest)

4. **Performance**
   - Test with 500+ pages PDF
   - Check memory usage
   - Verify lazy loading works
   - Check scroll performance

## 🎯 Priority Areas for Contribution

### High Priority
- [ ] Search functionality (text search within PDF)
- [ ] Mobile optimization (touch gestures)
- [ ] Internationalization (English, Korean, etc.)
- [ ] Unit tests
- [ ] Performance benchmarks

### Medium Priority
- [ ] Dark/Light theme toggle
- [ ] Annotation support
- [ ] Bookmark management
- [ ] Keyboard shortcuts customization

### Low Priority
- [ ] PDF form filling
- [ ] Digital signature
- [ ] Multiple PDF comparison

## 📚 Documentation

When adding new features, please update:
- README.md (if user-facing)
- CHANGELOG.md (version history)
- Code comments (for complex logic)

## ❓ Questions?

Feel free to open an issue with the "question" label.

## 🙏 Thank You!

Your contributions make this project better for everyone! 💪


