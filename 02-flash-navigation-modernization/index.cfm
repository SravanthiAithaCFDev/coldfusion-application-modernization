<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Flash to HTML Navigation Modernization</title>
  <link rel="stylesheet" href="assets/styles.css">
  <script defer src="assets/navigation.js"></script>
</head>
<body>
<a class="skip-link" href="#main">Skip to main content</a>
<header class="site-header">
  <div class="wrapper">
    <strong class="brand">Enterprise Application Demo</strong>
    <nav class="primary-nav" aria-label="Primary">
      <ul class="nav-list">
        <li><a href="index.cfm" aria-current="page">Home</a></li>
        <li class="has-submenu">
          <button type="button" class="submenu-toggle" aria-expanded="false" aria-controls="projects-submenu">Projects <span aria-hidden="true">&#9662;</span></button>
          <ul id="projects-submenu" class="submenu" hidden>
            <li><a href="#modernization">Modernization</a></li>
            <li><a href="#testing">Testing</a></li>
          </ul>
        </li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </nav>
  </div>
</header>
<main class="wrapper" id="main">
  <h1>Flash Menu Replacement: Modern Navigation</h1>
  <p>This independently developed example replaces the *concept* of a plugin-based Flash navigation menu with responsive HTML, CSS and JavaScript.</p>
  <section id="modernization"><h2>Modernization</h2><p>Navigation is now rendered using semantic HTML rather than an SWF asset.</p></section>
  <section id="testing"><h2>Testing</h2><p>Use keyboard Tab, Enter/Space, and Escape to interact with the Projects dropdown. Test at narrow screen widths.</p></section>
  <section id="contact"><h2>Contact</h2><p>Sample destination for the navigation demonstration.</p></section>
</main>
</body>
</html>
