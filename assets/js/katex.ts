// Safari does not let the keyboard focus a scrolling box without a tabindex.
const focusWhenScrollable = new ResizeObserver((entries) => {
  for (const { target } of entries) {
    const display = target.closest<HTMLElement>(".katex-display");
    if (!display) continue;
    if (display.scrollWidth > display.clientWidth) display.tabIndex = 0;
    else display.removeAttribute("tabindex");
  }
});

document.addEventListener("DOMContentLoaded", () => {
  renderMathInElement(document.body, {
    delimiters: [
      { left: "$$", right: "$$", display: true },
      { left: "$", right: "$", display: false },
      { left: "\\(", right: "\\)", display: false },
      { left: "\\[", right: "\\]", display: true },
    ],
    trust: (context) => ["\\htmlId", "\\href"].includes(context.command),
    strict: (errorCode) => (errorCode === "htmlExtension" ? "ignore" : "warn"),
    macros: {
      "\\eqref": "\\href{###1}{(\\text{#1})}",
      "\\ref": "\\href{###1}{\\text{#1}}",
      "\\label": "\\htmlId{#1}{}",
    },
  });

  for (const formula of document.querySelectorAll(
    ".katex-display > .katex > .katex-html",
  )) {
    focusWhenScrollable.observe(formula);
  }
});
