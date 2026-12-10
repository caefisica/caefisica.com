// Safari does not let the keyboard focus a scrolling box without a tabindex.
const focusWhenScrollable = new ResizeObserver((entries) => {
  for (const { target } of entries) {
    const box = target as HTMLElement;
    if (box.scrollWidth > box.clientWidth) box.tabIndex = 0;
    else box.removeAttribute("tabindex");
  }
});

for (const box of document.querySelectorAll(".math-scroll")) {
  focusWhenScrollable.observe(box);
}

const latex = (formula: HTMLElement) => {
  const fence = formula.classList.contains("math-block") ? "$$" : "$";
  return `${fence}${formula.dataset.tex}${fence}`;
};

// The copied text carries the LaTeX of each formula: a browser writes MathML as
// its letters, one per line. Part of a formula is copied as letters on one line.
document.addEventListener("copy", (event) => {
  const selection = getSelection();
  if (!selection?.rangeCount || !event.clipboardData) return;
  const range = selection.getRangeAt(0);
  const { commonAncestorContainer: common } = range;
  const parent = common instanceof Element ? common : common.parentElement;
  const formula = parent?.closest<HTMLElement>("[data-tex]");
  if (formula) {
    const letters = range.toString().trim();
    const drawn = Array.from(
      formula.querySelectorAll("math"),
      (math) => math.textContent,
    ).join("");
    const whole = letters.startsWith(drawn);
    event.clipboardData.setData("text/plain", whole ? latex(formula) : letters);
    event.preventDefault();
    return;
  }

  const copy = document.createElement("div");
  copy.append(range.cloneContents());
  const formulas = copy.querySelectorAll<HTMLElement>("[data-tex]");
  if (!formulas.length) return;
  event.clipboardData.setData("text/html", copy.innerHTML);

  for (const copied of formulas) copied.textContent = latex(copied);
  // innerText separates the paragraphs only in an element the page lays out.
  copy.style.cssText = "position: fixed; left: -100vw; width: 80vw";
  document.body.append(copy);
  event.clipboardData.setData("text/plain", copy.innerText);
  copy.remove();
  event.preventDefault();
});
