"""Run: python3 -I test_common.py"""

import json
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import (WITHDRAWN, career_physics, degree_text, excerpt, pay, physics, process,  # noqa: E402
                    lexicon, recase, repair,
                    skills, iso, iso_es, write)
from gobpe import label  # noqa: E402

# Shortened from SENAMHI and IGP bases as pypdf extracts them: table cells
# broken over lines, a rule about proof between lists, a letterhead.
SENAMHI = """Conocimientos para
el puesto y/o cargo
Conocimiento en procesamiento y control de calidad
de datos climatológicos. Conocimiento de las
condiciones océano-atmosféricas asociadas al ENSO.
• No requieren documentación que lo sustente, por lo que se validará en la Entrevista Personal.
FUNCIONES DEL PUESTO:

a) Analizar la información climática observada en las estaciones
b) Procesar series de datos climáticos de calidad
"Decenio de la Igualdad de Oportunidades para Mujeres y Hombres"
CONDICIONES ESENCIALES DEL CONTRATO
CRONOGRAMA Y ETAPAS DE LA CONVOCATORIA
1 Publicación en Talento Perú 04/11/2026
3 Evaluación curricular 17/11/2026 y 18/11/2026
5 Evaluación técnica 18/11/2026
6 Entrevista personal 18/11/2026
evaluación curricular 30% evaluación técnica 30% entrevista personal 40%
"""
IGP = """Se debe declarar en la ficha de postulación
a) Conocimientos técnicos: (***)
- Manejo de Linux y Terminal.
- Conocimientos y manejo de lenguaje de programación (python).
b) Cursos y/o programas de especialización
"""

for name, want in [  # file names gob.pe publishes
    ("15%20-tecnico%20investigador_vi%5br%5d%5br%5d(2).pdf", "Tecnico investigador vi"),
    ("001-tdr-investigador-iv-1-r-r-1-r.pdf", "Investigador iv"),
    ("perfil-del-puesto-analista-opr.pdf", "Analista opr"),
    ("bases-cas-005-2026-oa(2).pdf", ""),
]:
    if (got := label(name)) != want:
        sys.exit(f"FAIL label {name}: {got!r}")

CASES = [
    ("Bachiller en Física, Ingeniería Física o Matemática", ["Física", "Ingeniería física"]),
    ("Egresado universitario de la carrera profesional de FÍSICA", ["Física"]),
    ("Licenciado en Física Médica, colegiado", ["Física médica"]),
    ("CAS 006 FISICO MEDICO INEN", ["Física médica"]),
    ("Estadística, Economía, Matemática, Física o afines", ["Física"]),
    ("Titulado en Geofísica o Ingeniería Geológica", ["Geofísica"]),
    ("Licenciado en Terapia Física y Rehabilitación", []),
    ("Médico físico rehabilitador", []),
    ("Docente de Educación Física", []),
    ("Supervisor de seguridad física", []),
    ("Analista de saneamiento físico legal", []),
    ("Analista de laboratorio físico-químico", []),
    ("Presentar la documentación en físico o virtual", []),
    ("Digitar información desde las planillas físicas", []),
    ("Bachiller en ingeniería civil, mecánica de fluidos y conocimiento básico", []),
    ("Ingeniero físico o electrónico", ["Ingeniería física"]),
    ("alista Contable os y 00/100 S Jr. Telé 1570 www físico de bien la institució", []),
]

AD_CASES = [
    ("Requisitos: bachiller en Estadística, Matemáticas, Física o afines.", ["Física"]),
    ("Requisitos: egresado de la carrera de Física. De preferencia con maestría.", ["Física"]),
    ("Estudiante de últimos ciclos o egresado de Ing. Física/Química.", ["Ingeniería física"]),
    ("Buscamos un ingeniero geofísico para incorporarse al equipo.", ["Geofísica"]),
    ("Docente virtual - Matemática, Física y Química.", ["Física"]),
    ("Ing. Software, Ing. Informática, matemáticos o físicos.", ["Física"]),
    ("Experiencia en modelamiento de datos conceptual, lógico y físico.", []),
    ("Ordenar el archivo físico y digital. Profesional en administración.", []),
    ("No discriminamos por condición económica, social, física, mental.", []),
    ("Analista de riesgo legal - ubicación física: Huancayo. Carrera de Derecho.", []),
    ("Realizar inventarios de stock físico. Egresado de ingeniería industrial.", []),
    ("Curso: disfunción física. Carrera: terapia física y rehabilitación.", []),
    ("Conocimientos en servidores físicos y sistemas operativos.", []),
    ("Perfil profesional: interpretar información geológica, geoquímica y geofísica.", []),
    ("Cursos o certificaciones en operación de equipos geofísicos.", []),
    ("Revisión de información geológica, estructural, geoquímica, geofísica y de perforación.", []),
    ("Perfil profesional titulado en ingeniería geológica, geofísica, minas.", ["Geofísica"]),
    ("Brindar tutoría a los estudiantes en las asignaturas de civil, química, matemáticas, física.", []),
    ("Estudiante del 7mo ciclo de las carreras de Matemática, Física o afines.", ["Física"]),
    ("Docente para los cursos de Física General y Cálculo.", ["Física"]),
    ("Requisitos: Profesional Titulado en Medicina Profesional Titulado en Física.", ["Física"]),
    ("Requisitos: Titulado en Ing. Química, Ing. de Materiales, Física o carreras afines.", ["Física"]),
]

fails = 0
for test, cases in ((physics, CASES), (career_physics, AD_CASES)):
    for text, want in cases:
        got = test(text)
        if got != want:
            fails += 1
            print(f"FAIL {test.__name__}({text!r}) = {got}, want {want}")

for got, want in [
    (skills("Conocimiento de Python, R y MATLAB; manejo de ArcGIS"), ["Python", "R", "MATLAB", "SIG"]),
    (skills("Registrar su correo electrónico. Salud física y mental para ejercer la docencia."), []),
    (skills("Experiencia en docencia universitaria; Ingeniería Electrónica"), ["Electrónica", "Docencia"]),
    (physics(degree_text("Gozar de buena salud física. Formación académica: Bachiller en Física.")), ["Física"]),
    (physics(degree_text("Salud física y mental. " + "x " * 400 + "Especialidad: Ingeniería Civil")), []),
    (excerpt("ﬁ Licenciado en Física"), "ﬁ Licenciado en Física"),
    (excerpt("Tienda física. Bachiller en Física", size=20), "Tienda física. Bachi"),
    (excerpt("Tienda física. Bachiller en Física", size=20, career=True), "hiller en Física"),
    (pay("Remuneración mensual: S/ 3,380.00 (Tres mil)"), 3380.0),
    (pay("Subvención económica mensual de S/. 1500"), 1500.0),
    (pay("Remuneración según escala"), None),
    (pay("REMUNERACIÓN MENSUAL S/ 6 564.19 (SEIS MIL)"), 6564.0),
    (pay("Remuneración mensual S/ 1500 30 días"), 1500.0),
    (excerpt("Bachiller en Física. Enviar CV a rrhh.lima@empresa.com.pe o al 987 654 321"),
     "Bachiller en Física. Enviar CV a o al"),
    (excerpt("Bachiller en Física, año 2025, código 016"), "Bachiller en Física, año 2025, código 016"),
    (excerpt("CAS N° 002-2026-IGP, Física, central (01) 317-2300"), "CAS N° 002-2026-IGP, Física, central"),
    (iso("14/04/2021"), "2021-04-14"),
    (iso("01-04-2026 09:47:39"), "2026-04-01"),
    (iso_es("19 de junio de 2025"), "2025-06-19"),
    (process(SENAMHI)["stages"], [{"name": "Evaluación curricular", "weight": 30},
                                  {"name": "Evaluación de conocimientos", "weight": 30},
                                  {"name": "Entrevista personal", "weight": 40}]),
    (process(SENAMHI)["days"], 14),
    (process(SENAMHI)["duties"], ["Analizar la información climática observada en las estaciones",
                                  "Procesar series de datos climáticos de calidad"]),
    (process(SENAMHI)["knowledge"], ["Conocimiento en procesamiento y control de calidad de datos climatológicos",
                                     "Conocimiento de las condiciones océano-atmosféricas asociadas al ENSO"]),
    (process(IGP)["knowledge"], ["Manejo de Linux y Terminal", "Conocimientos y manejo de lenguaje de programación (python)"]),
    (process(IGP)["duties"], []),
    (process("Sin cronograma. Entrevista 40%")["days"], None),
]:
    if got != want:
        fails += 1
        print(f"FAIL got {got}, want {want}")

with tempfile.TemporaryDirectory() as tmp:
    out = os.path.join(tmp, "src.json")
    ad = {"id": "a", "physics": True, "state": "activo", "title": "Docente de Física"}
    write(out, [ad, {"id": "b", "physics": True}, {"id": "c", "physics": True}])
    write(out, [ad], drop={"c"})
    got = {r["id"]: r.get("state") for r in json.load(open(out))}
    if got != {"a": "activo", "b": WITHDRAWN}:
        fails += 1
        print(f"FAIL write kept {got}")

words = lexicon(["Se busca un analista electrónico para la entidad.", "Las convocatorias de la entidad IGP.",
                 "El área de la entidad IGP en Lima, cada estación."])
for title, want in [
    ("UN (01) ANALISTA ELECTRONICO N° 3 ESTACION SAN LORENZO (HLM)",
     "Un (01) analista electrónico N° 3 estación San Lorenzo (HLM)"),
    ("PRACTICANTE IGP LIMA", "Practicante IGP Lima"),
    ("Docente de Física", "Docente de Física"),
    ("ANALISTA CLIMATOLOGICO D.LEG N° 1057 EHA", "Analista climatológico D.Leg N° 1057 EHA"),
    ("OBSERVADOR METEOROL¿¿GICO", "Observador meteorológico"),
    ("APOYO EN LA EHA PUENTE COINA, SAN MARTIN Y ANCASH", "Apoyo en la EHA puente Coina, San Martín y Áncash"),
]:
    if (got := recase(repair(title), words)) != want:
        fails += 1
        print(f"FAIL recase got {got!r}, want {want!r}")

print("ok" if not fails else f"{fails} failed")
sys.exit(1 if fails else 0)
