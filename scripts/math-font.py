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
from fontTools.ttLib import TTFont

CSS = Path("assets/css/math.css")
STATIC = Path("static")
FAMILY = "caefisica Math"
PRIMES = (0x2032, 0x2033, 0x2034)
LETTERS = range(0x1D400, 0x1D7CC)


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
    rename(font)
    options = subset.Options(layout_features=[], name_IDs=["*"], flavor="woff2")
    options.drop_tables += ["FFTM", "PfEd"]
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=subset.parse_unicodes("".join(characters.split())))
    subsetter.subset(font)
    target.parent.mkdir(parents=True, exist_ok=True)
    subset.save_font(font, target, options)
    print(target, target.stat().st_size)
