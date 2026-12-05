# wewaymethod.com

The static site for wewaymethod.com: `index.html`, `assets/`, and `CNAME`. No build step on GitHub; the page is generated elsewhere and committed here.

This branch (`gh-pages`) holds only the site. The paper and Lean proofs live on `main`. Because the two branches hold different files, GitHub shows `gh-pages` as many commits "behind" and "ahead" of `main`. That is expected: never merge `main` into `gh-pages` or the other way round.

## Analytics and cookies
Google Analytics 4 is on the page, but it only loads after a visitor says yes on the cookie bar. Nothing is tracked unless they agree.

## Speaker files kept on purpose
Speaker and booking content is hidden for now. These files are not linked from the live page but stay here so the content can be switched back on without re-adding them: `assets/SHILLS-banner.png`, `assets/SHILLS-headshot.jpg`, `assets/banner.webp`, `assets/nfc-main.webp`, `assets/nfc-kawaii.webp`, `assets/nftnyc.webp`, `assets/signOrange.webp`. Do not delete them.

## Hosting (GitHub Pages)
- Settings > Pages > Source: Deploy from a branch > `gh-pages`, folder `/ (root)`.
- Custom domain: `wewaymethod.com`, with "Enforce HTTPS" on.
- DNS at the domain host: four `A` records on `@` (185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153) and a `CNAME` for `www` to `shills81.github.io`.

Credit: Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills). Paper and drawings CC BY 4.0. The marks are not licensed.
