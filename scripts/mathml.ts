// Adapts the MathML that Typst writes to what a browser draws. scripts/math.ts
// calls it for each formula.

type Element = { tag: string; attributes: string; children: Node[] };
type Node = Element | string;

const TALL = new Set([
  "mfrac",
  "mover",
  "mroot",
  "msqrt",
  "mtable",
  "munder",
  "munderover",
]);
const LARGE_OPERATOR = /[∏∑∫∬∭∮⋂⋃]/;
const SLANTED = /^[𝐹𝐽𝑀𝑁𝑃𝑇𝑈𝑉𝑊𝑌𝑭𝑴𝑵𝑷𝑻𝑼𝑽𝑾𝒀𝒥𝒩𝒯𝒳𝛤𝛹𝜏]$/u;
const FENCE = /^[()[\]{}|‖⟨⟩]$/;
const OPENING = /^[([{⟨]$/;
const CLOSING = /^[)\]}⟩]$/;
const PRIME = /^[′″‴]$/;
const BREAK = /^([=≠≡≈≃≅∼∝<>≤≥≪≫∈→⇒⇔⟶⟹⟺+−±×⋅,;]|&lt;|&gt;)$/;

// A combining accent has no width, so a browser centres its origin and draws it
// to the left of the letter. These are the same marks with a width.
const SPACING_ACCENTS: Record<string, string> = {
  "\u0304": "\u00AF",
  "\u0307": "\u02D9",
  "\u0308": "\u00A8",
  "\u030A": "\u02DA",
};

// An inline formula with less text than this fits on a phone's line.
const LONG = 20;
const SHORTEST_PIECE = 6;

function parse(html: string): Element {
  const root: Element = { tag: "", attributes: "", children: [] };
  const open = [root];
  for (const [token, close, tag, attributes, empty] of html.matchAll(
    /<(\/?)(\w+)([^>]*?)(\/?)>|[^<]+/g,
  )) {
    const parent = open[open.length - 1]!;
    if (close) open.pop();
    else if (!tag) parent.children.push(token);
    else {
      const element = { tag, attributes: attributes!, children: [] };
      parent.children.push(element);
      if (!empty) open.push(element);
    }
  }
  return root;
}

const write = (node: Node): string =>
  typeof node === "string"
    ? node
    : `<${node.tag}${node.attributes}>${node.children.map(write).join("")}</${node.tag}>`;

const text = (node: Node): string =>
  typeof node === "string" ? node : node.children.map(text).join("");

const isElement = (node: Node | undefined, tag: string): node is Element =>
  typeof node === "object" && node.tag === tag;

const isTall = (node: Node): boolean =>
  typeof node === "string"
    ? LARGE_OPERATOR.test(node)
    : TALL.has(node.tag) || node.children.some(isTall);

// A browser stretches a hat to the width of its letter and a bracket to the
// exact height of its content. LaTeX keeps both at their normal size unless
// the accent is a wide one or the content is tall.
function keepSize(node: Node): void {
  if (typeof node === "string") return;
  node.children.forEach(keepSize);
  const first = node.children[0];
  const last = node.children[node.children.length - 1];
  const marks: (Node | undefined)[] = [];
  if (node.tag === "mover" && node.attributes.includes('accent="true"')) {
    if (isElement(first, "mi") || isElement(first, "mn")) marks.push(last);
  } else if (node.tag === "mrow" && !node.children.some(isTall)) {
    marks.push(...[first, last].filter((it) => it && FENCE.test(text(it))));
  }
  for (const mark of marks) {
    if (isElement(mark, "mo") && !mark.attributes) {
      mark.attributes = ' stretchy="false"';
    }
  }
}

// WebKit does not know every accent as one, such as the arrow of \vec, and puts
// the space of an operator on both sides of it.
function widenAccents(node: Node): void {
  if (typeof node === "string") return;
  node.children.forEach(widenAccents);
  const mark = node.children[1];
  if (node.tag !== "mover" || !isElement(mark, "mo")) return;
  mark.children = [SPACING_ACCENTS[text(mark)] ?? text(mark)];
  if (node.attributes.includes('accent="true"')) {
    mark.attributes += ' lspace="0em" rspace="0em"';
  }
}

// Typst writes some primes beside their letter: k ′, or k and then ′ with the
// subscript of k. Only a prime in a superscript is raised.
function raisePrimes(node: Node): void {
  if (typeof node === "string") return;
  node.children.forEach(raisePrimes);
  if (/^m(sub|sup|subsup)$/.test(node.tag)) return;
  const children: Node[] = [];
  for (const child of node.children) {
    const base = children[children.length - 1];
    const scripts = isElement(child, "msub") ? child.children : [child];
    const [prime, subscript] = scripts;
    if (!base || !isElement(prime, "mo") || !PRIME.test(text(prime))) {
      children.push(child);
      continue;
    }
    prime.attributes = "";
    children[children.length - 1] = subscript
      ? { tag: "msubsup", attributes: "", children: [base, subscript, prime] }
      : { tag: "msup", attributes: "", children: [base, prime] };
  }
  node.children = children;
}

// An operator that is a whole script, as in μ⁺, is a sign. WebKit puts the
// space of an operator beside it.
function tightenScripts(node: Node): void {
  if (typeof node === "string") return;
  node.children.forEach(tightenScripts);
  if (!/^m(sub|sup|subsup)$/.test(node.tag)) return;
  for (const script of node.children.slice(1)) {
    if (isElement(script, "mo") && !script.attributes.includes("space=")) {
      script.attributes += ' lspace="0em" rspace="0em"';
    }
  }
}

// The font gives these letters the width of their top, and a subscript goes
// under it. math.css moves the subscript back.
function tuckSubscripts(node: Node): void {
  if (typeof node === "string") return;
  node.children.forEach(tuckSubscripts);
  if (!/^msub(sup)?$/.test(node.tag) || node.attributes) return;
  if (SLANTED.test(text(node.children[0]!))) node.attributes = ' class="tuck"';
}

// No browser breaks a line inside <math>. A long inline formula becomes several
// <math> elements that end at an operator outside brackets, as in LaTeX.
function breakLines(math: Element): Element[] {
  if (text(math).length < LONG) return [math];
  const pieces: Element[] = [{ ...math, children: [] }];
  let depth = 0;
  let left = text(math).length;
  for (const [index, node] of math.children.entries()) {
    const piece = pieces[pieces.length - 1]!;
    piece.children.push(node);
    const symbol = text(node);
    left -= symbol.length;
    if (!isElement(node, "mo")) continue;
    if (OPENING.test(symbol)) depth++;
    if (CLOSING.test(symbol)) depth--;
    const unary = isElement(math.children[index - 1], "mo") && symbol !== ",";
    if (depth !== 0 || !BREAK.test(symbol) || unary) continue;
    if (text(piece).length < SHORTEST_PIECE || left < SHORTEST_PIECE) continue;
    // An operator at the end of its parent loses the spaces of an infix one.
    if (!node.attributes.includes("form=")) node.attributes += ' form="infix"';
    pieces.push({ ...math, children: [] });
  }
  return pieces;
}

export function adapt(html: string, type: "block" | "inline"): string {
  const root = parse(html);
  keepSize(root);
  widenAccents(root);
  raisePrimes(root);
  tightenScripts(root);
  tuckSubscripts(root);
  const math = root.children.find((node) => isElement(node, "math"));
  // A formula that is only a \tag has nothing to draw.
  if (!math?.children.length) return "";
  const pieces = type === "inline" ? breakLines(math) : [math];
  return pieces.map(write).join("<wbr>");
}
