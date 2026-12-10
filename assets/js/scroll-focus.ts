// Safari does not let the keyboard focus a scrolling box without a tabindex.
const focusWhenScrollable = new ResizeObserver((entries) => {
  for (const { target } of entries) {
    const box = target as HTMLElement;
    if (box.scrollWidth > box.clientWidth) box.tabIndex = 0;
    else box.removeAttribute("tabindex");
  }
});

for (const box of document.querySelectorAll(
  ".math-scroll, .table-scroll, .opp-cal-wrap",
)) {
  focusWhenScrollable.observe(box);
}
