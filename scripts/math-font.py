# Writes the math fonts in static/fonts/math from NewCMMath-Regular.otf, which is
# in https://mirrors.ctan.org/fonts/newcomputermodern.zip. Each @font-face rule
# of "caefisica Math" in math.css gives a file and its characters, so run this
# again after you change a unicode-range:
#
#   uvx --from 'fonttools[woff]==4.69.1' python scripts/math-font.py NewCMMath-Regular.otf
import re
import sys
from pathlib import Path

from fontTools import subset
from fontTools.misc.roundTools import otRound
from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.t2CharStringPen import T2CharStringPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

CSS = Path("assets/css/math.css")
STATIC = Path("static")
FAMILY = "caefisica Math"
PRIMES = (0x2032, 0x2033, 0x2034)
LETTERS = range(0x1D400, 0x1D7CC)
# Dot, dots, bar, hat, tilde, ring and arrow, in the forms Typst writes.
ACCENTS = (0x00A8, 0x00AF, 0x02D9, 0x02DA, 0x02DC, 0x0302, 0x0303, 0x20D7)
# Font units of 1000. Formulas are 18px, so this is 1px.
RULE = 56


def use_script_primes(font):
    # The default prime is as tall as a letter and belongs on the line. MathML
    # sets it as a superscript, and Chrome does not apply the ssty feature that
    # would choose this smaller one.
    small = {prime: f"{font.getBestCmap()[prime]}.st" for prime in PRIMES}
    for table in font["cmap"].tables:
        if table.isUnicode():
            table.cmap.update(small)


def widen_slanted_letters(font):
    # The top of a letter such as P reaches past its width by its italic
    # correction. LaTeX adds that space before what follows, and browsers do not.
    info = font["MATH"].table.MathGlyphInfo.MathItalicsCorrectionInfo
    corrections = dict(zip(info.Coverage.glyphs, info.ItalicsCorrection))
    letters = {name for code, name in font.getBestCmap().items() if code in LETTERS}
    for name in letters & corrections.keys():
        width, bearing = font["hmtx"][name]
        font["hmtx"][name] = (width + corrections[name].Value, bearing)


def seat_accents(font):
    # The font draws an accent high above the baseline, and draws a combining one
    # left of its origin with no width. Safari stacks the glyph's box on the
    # letter and centres that width, so the accent floats or sits beside it.
    # Chrome and Firefox measure the ink and do not mind either way.
    attachments = font["MATH"].table.MathGlyphInfo.MathTopAccentAttachment
    positions = dict(
        zip(attachments.TopAccentCoverage.glyphs, attachments.TopAccentAttachment)
    )
    glyphs = font.getGlyphSet()
    charstrings = font["CFF "].cff.topDictIndex[0].CharStrings
    for name in {font.getBestCmap()[code] for code in ACCENTS}:
        bounds = BoundsPen(glyphs)
        glyphs[name].draw(bounds)
        left, bottom, right, _ = bounds.bounds
        width = otRound(max(glyphs[name].width, right - left + 40))
        shift = otRound((width - (right - left)) / 2 - left)
        pen = T2CharStringPen(width, glyphs)
        glyphs[name].draw(TransformPen(pen, (1, 0, 0, 1, shift, -bottom)))
        old = charstrings[name]
        charstrings[name] = pen.getCharString(old.private, old.globalSubrs)
        font["hmtx"][name] = (width, otRound(left + shift))
        if name in positions:
            positions[name].Value += shift


def thicken_rules(font):
    # Safari draws no line for a fraction whose rule is under 1px on a screen
    # with one pixel per point.
    constants = font["MATH"].table.MathConstants
    for name in ("Fraction", "Radical", "Overbar", "Underbar"):
        getattr(constants, f"{name}RuleThickness").Value = RULE


def rename(font):
    # The GUST Font License asks a changed font to use another name.
    names = font["name"]
    names.names = [record for record in names.names if record.nameID in (0, 13, 14)]
    for name_id, value in (
        (1, FAMILY),
        (2, "Regular"),
        (4, FAMILY),
        (6, FAMILY.replace(" ", "")),
    ):
        names.setName(value, name_id, 3, 1, 0x409)
    cff = font["CFF "].cff
    cff.fontNames = [FAMILY.replace(" ", "")]
    cff.topDictIndex[0].FullName = FAMILY
    cff.topDictIndex[0].FamilyName = FAMILY


for rule in re.findall(r"@font-face \{(.*?)\}", CSS.read_text(), re.S):
    if FAMILY not in rule:
        continue
    target = STATIC / re.search(r'url\("/(.+?)"\)', rule)[1]
    characters = re.search(r"unicode-range:(.+?);", rule, re.S)[1]
    font = TTFont(sys.argv[1])
    use_script_primes(font)
    widen_slanted_letters(font)
    seat_accents(font)
    thicken_rules(font)
    rename(font)
    options = subset.Options(layout_features=[], name_IDs=["*"], flavor="woff2")
    options.drop_tables += ["FFTM", "PfEd"]
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=subset.parse_unicodes("".join(characters.split())))
    subsetter.subset(font)
    target.parent.mkdir(parents=True, exist_ok=True)
    subset.save_font(font, target, options)
    print(target, target.stat().st_size)
