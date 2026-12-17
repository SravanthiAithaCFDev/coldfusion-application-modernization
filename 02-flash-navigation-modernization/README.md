# ColdFusion Legacy Flash Navigation Modernization

**Flash/SWF-based site navigation → HTML5, CSS, and JavaScript**

This independently written portfolio demonstration is inspired by my professional experience supporting the modernization of the ODOT FSMIS ColdFusion application, including replacing legacy Flash-based navigation with modern front-end technologies. It is **not** copied from the ODOT application.

## Business problem

Legacy Flash menus depend on unsupported browser plugins, contributing to compatibility, maintenance, and accessibility concerns. Adobe ended Flash Player support on December 31, 2020. This demo shows how an application can move navigation into standards-based web markup while retaining menu structure and dropdown interaction.

## Before and after

| Before | After |
|---|---|
| Flash navigation referenced by `<object>` and an `.swf` file | Native `<nav>`, links, and a dropdown button |
| Plugin-dependent rendered menu | Browser-native HTML/CSS/JavaScript |
| Menu behavior packaged in Flash asset | Maintainable JavaScript disclosure logic |
| Accessibility requires separate analysis | Keyboard-operated button, skip link, visible focus (not a WCAG compliance claim) |

See [the annotated historical Flash embedding example](docs/legacy-flash-example.md). The historical snippet is illustrative only; **no Flash binary is included or executed**.

## Files

- `Application.cfc` : minimal ColdFusion application configuration
- `index.cfm` : working modern navigation page
- `assets/styles.css` : responsive styling, focus indicators, dropdown presentation
- `assets/navigation.js` : click toggling, `aria-expanded`, outside-click close, and Escape behavior
- `docs/legacy-flash-example.md` : archival-style embedding snippet and migration explanation

## Run locally

1. Place this folder inside the web root of an Adobe ColdFusion server.
2. Open `http://localhost:<port>/<folder>/index.cfm` (adjust host, port, and web-root path).
3. Open `Projects`, select a submenu link, and try Tab / Enter / Space / Escape.
4. Resize the window to verify the mobile layout.

No database or external dependencies are required.

## Validation checklist

- [ ] Load the ColdFusion page successfully.
- [ ] Expand/collapse Projects by mouse click and keyboard activation.
- [ ] Escape closes the dropdown and restores focus to Projects.
- [ ] Clicking outside closes the dropdown.
- [ ] Tab moves to menu links and visible focus appears.
- [ ] Skip-to-content link works.
- [ ] At mobile width, items stack without horizontal overflow.
- [ ] No Flash plugin or SWF request is needed.

## Validation Status

**Status: Completed - Locally Tested**

The Flash-to-HTML Navigation Modernization demo
was successfully deployed and tested on a local
Adobe ColdFusion 2023 server.

### Test Environment
- Application Server: Adobe ColdFusion 2023
- Environment: Local Development
- Testing Type: Manual Functional Testing

### Results
- Application Deployment: Successful
- Application Execution: Successful
- Observed Functionality: Working as Expected

### Conclusion
The modernized navigation demonstration was
successfully deployed and functionally validated
in a local ColdFusion 2023 environment.

## Engineering notes

The goal is not merely restyling an HTML menu; it is **removing the SWF dependency** and rebuilding the navigation's appearance and interaction using web standards. This example is a simplified reconstruction, not a complete recreation of the ODOT menu design or feature set. Actual enterprise replacements also require inventorying real menu items, role/access rules, target URLs, user flows, regression checks, and accessibility testing.

Runtime testing on Adobe ColdFusion and assistive technologies has **not** been performed in this environment.

## References

- Adobe Flash Player EOL: https://www.adobe.com/uk/products/flashplayer/end-of-life-alternative.html
- W3C disclosure navigation example: https://www.w3.org/WAI/ARIA/apg/patterns/disclosure/examples/disclosure-navigation/

## Confidentiality

All examples are original and use fictional navigation content. No employer source code, data, assets or internal URLs are included.
