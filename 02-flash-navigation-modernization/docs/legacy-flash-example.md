# Before: historical Flash/SWF navigation integration

The following is a **synthetic, explanatory example**, not source code from ODOT or any employer. It shows the kind of markup previously used to embed a Flash navigation file in a ColdFusion page. It is **not intended to run** and there is no SWF file in this repository.

```html
<!-- Historical illustration only: do not deploy -->
<object data="navigation.swf" type="application/x-shockwave-flash" width="760" height="65">
    <param name="movie" value="navigation.swf">
    <p>Navigation requires an unsupported Flash plugin.</p>
</object>
```

## What changed?

- **Old dependence:** browser needed Flash plugin and `navigation.swf` binary to render the menu.
- **New page:** `index.cfm` contains native HTML `<nav>`, `<ul>`, links, and a disclosure button.
- **Behavior:** `assets/navigation.js` toggles the dropdown without Flash and updates `aria-expanded`.
- **Presentation:** `assets/styles.css` handles screen sizes and visible keyboard focus.
- **Verification:** navigation should work with mouse and keyboard; no Flash plugin is needed in the new page.

Adobe ended support for Flash Player on December 31, 2020, and blocked Flash content beginning January 12, 2021. See: https://www.adobe.com/uk/products/flashplayer/end-of-life-alternative.html

For the disclosure pattern and keyboard behavior, see: https://www.w3.org/WAI/ARIA/apg/patterns/disclosure/examples/disclosure-navigation/
