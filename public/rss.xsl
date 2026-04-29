<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:atom="http://www.w3.org/2005/Atom">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title><xsl:value-of select="/rss/channel/title"/> — RSS feed</title>
        <meta name="robots" content="noindex"/>
        <link rel="icon" type="image/svg+xml" href="/favicon.svg"/>
        <style>
          :root {
            --bg: #fafaf7;
            --bg-soft: #f3f1ea;
            --bg-card: #ffffff;
            --text: #0a0a09;
            --text-muted: #57534e;
            --text-faint: #a8a29e;
            --rule: #e7e5e0;
            --amber: #b45309;
            --cyan: #06b6d4;
          }
          @media (prefers-color-scheme: dark) {
            :root {
              --bg: #0a0a09;
              --bg-soft: #14130f;
              --bg-card: #1c1b17;
              --text: #f7f5ef;
              --text-muted: #a8a29e;
              --text-faint: #57534e;
              --rule: #292724;
              --amber: #fbbf24;
            }
          }
          *, *::before, *::after { box-sizing: border-box; }
          body {
            margin: 0;
            font-family: -apple-system, 'Segoe UI', system-ui, sans-serif;
            background: var(--bg);
            color: var(--text);
            line-height: 1.55;
            -webkit-font-smoothing: antialiased;
          }
          .wrap { width: min(100% - 2rem, 56rem); margin-inline: auto; }
          header {
            padding: 3rem 0 2rem;
            border-bottom: 1px solid var(--rule);
            margin-bottom: 2rem;
          }
          .kicker {
            font-family: ui-monospace, monospace;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--amber);
            margin: 0 0 0.5rem;
          }
          h1 {
            font-family: 'Iowan Old Style', Georgia, serif;
            font-size: clamp(2rem, 5vw, 3rem);
            line-height: 1;
            letter-spacing: -0.03em;
            margin: 0 0 0.5rem;
            font-weight: 400;
          }
          h1 em { font-style: italic; color: var(--amber); }
          .lede {
            color: var(--text-muted);
            max-width: 36rem;
            margin: 0 0 1.5rem;
            font-size: 1.05rem;
          }
          .help {
            background: var(--bg-card);
            border: 1px solid var(--rule);
            border-radius: 12px;
            padding: 1.25rem 1.5rem;
            font-size: 0.95rem;
            color: var(--text-muted);
          }
          .help strong { color: var(--text); }
          .help a { color: var(--text); font-weight: 500; }
          .help code {
            font-family: ui-monospace, 'SF Mono', Menlo, monospace;
            font-size: 0.86em;
            background: var(--bg-soft);
            padding: 0.1em 0.4em;
            border-radius: 4px;
            border: 1px solid var(--rule);
          }
          .items {
            list-style: none;
            padding: 0;
            margin: 0 0 4rem;
          }
          .item {
            border-bottom: 1px solid var(--rule);
            padding: 1.5rem 0;
          }
          .item-meta {
            font-family: ui-monospace, 'SF Mono', Menlo, monospace;
            font-size: 0.72rem;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            color: var(--text-faint);
            margin: 0 0 0.5rem;
          }
          .item-title {
            font-family: 'Iowan Old Style', Georgia, serif;
            font-size: 1.5rem;
            line-height: 1.15;
            letter-spacing: -0.02em;
            font-weight: 400;
            margin: 0 0 0.5rem;
          }
          .item-title a {
            color: var(--text);
            text-decoration: none;
            background: linear-gradient(currentColor, currentColor) no-repeat 0 100% / 100% 1px;
            transition: background-size 200ms;
          }
          .item-title a:hover {
            color: var(--amber);
            background-size: 100% 2px;
          }
          .item-desc { color: var(--text-muted); margin: 0; }
          footer {
            padding: 2rem 0 3rem;
            border-top: 1px solid var(--rule);
            color: var(--text-faint);
            font-size: 0.85rem;
            font-family: ui-monospace, 'SF Mono', Menlo, monospace;
          }
        </style>
      </head>
      <body>
        <div class="wrap">
          <header>
            <p class="kicker">RSS feed · <xsl:value-of select="/rss/channel/title"/></p>
            <h1>Subscribe to <em>updates</em>.</h1>
            <p class="lede"><xsl:value-of select="/rss/channel/description"/></p>
            <div class="help">
              <p style="margin:0 0 0.5rem"><strong>What is this page?</strong> This is an RSS feed — a way to subscribe to new posts in a reader app, so you don't have to check the site manually.</p>
              <p style="margin:0">Copy this URL — <code><xsl:value-of select="/rss/channel/atom:link/@href"/></code> — and paste it into an RSS reader like <a href="https://feedly.com">Feedly</a>, <a href="https://netnewswire.com">NetNewsWire</a>, or <a href="https://reederapp.com">Reeder</a>.</p>
            </div>
          </header>

          <ol class="items">
            <xsl:for-each select="/rss/channel/item">
              <li class="item">
                <p class="item-meta">
                  <xsl:value-of select="substring(pubDate, 1, 16)"/>
                </p>
                <h2 class="item-title">
                  <a>
                    <xsl:attribute name="href">
                      <xsl:value-of select="link"/>
                    </xsl:attribute>
                    <xsl:value-of select="title"/>
                  </a>
                </h2>
                <p class="item-desc"><xsl:value-of select="description"/></p>
              </li>
            </xsl:for-each>
          </ol>

          <footer>
            <a href="/" style="color: inherit; text-decoration: none;">← Back to site</a>
          </footer>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
