# StructureMaps und `rules.json`

Hier liegen die FHIR StructureMaps (FML, `*.map`), die eine `QuestionnaireResponse` in `Observation`s überführen, und die Datei
`rules.json`, die festlegt, **welche Maps für welchen Fragebogen gelten**.

## Wofür das Ganze

Der PräNUDGE-FHIR-Server wendet die Maps an, sobald eine `QuestionnaireResponse` gespeichert wurde. Das übernimmt der
**Transform-Service** (Repository `hapi-fhir-jpaserver-prenudge`, Ordner `transform-service/`; Entscheidung: ADR-012 in
`prenudge-doc`). Er kompiliert die Maps beim Build mit [MaLaC-HD](https://gitlab.com/cdehealth/malac-hd) zu Python-Skripten und
führt sie bei jeder neuen Antwort aus. Die erzeugten Observations erscheinen wenige Sekunden nach dem Speichern der Antwort.

Eine Map nennt nirgends, auf welchen Fragebogen sie passt (sie liest nur `linkId`s). Diese Zuordnung steht deshalb in
`rules.json`. **Nur Maps, die in `rules.json` stehen, werden angewendet.** Eine Map ohne Eintrag bleibt wirkungslos, ohne
dass der Server das meldet. Beim Build erscheint dafür eine Warnung (siehe unten).

## Aufbau von `rules.json`

```json
{
  "description": "...",
  "rules": [
    {
      "id": "nutrition-fruit-vegetable",
      "match": {
        "resourceType": "QuestionnaireResponse",
        "questionnaire": "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/NutritionFruitVegetableQuestionnaire"
      },
      "maps": [
        "at-prenudge-nutrition-fruitportions-mapping.map",
        "at-prenudge-nutrition-vegetableportions-mapping.map"
      ]
    }
  ],
  "withoutMap": [
    { "questionnaire": "https://.../WorkAbilityIndexQuestionnaire", "reason": "Noch keine Map vorhanden." }
  ]
}
```

| Feld | Bedeutung |
|---|---|
| `rules[].id` | Eindeutiger Name der Regel (erscheint im Log des Transform-Service). |
| `rules[].match` | Wann die Regel gilt. Alle Felder müssen passen. `questionnaire` ist die kanonische URL des Fragebogens, eine angehängte Version (`…\|0.9.0`, Fragebögen sind seit #72 einzeln versioniert) wird ignoriert; alle Versionen eines Fragebogens verwenden dieselben Maps. Versionsabhängige Maps erst bei der ersten inkompatiblen Änderung (#82). Statt eines Strings ist auch eine **Liste** von URLs erlaubt (eine davon muss passen). |
| `rules[].maps` | Dateinamen der Maps (in diesem Ordner). **Alle** Maps der Regel werden ausgeführt, die erzeugten Observations zusammen gespeichert. |
| `withoutMap` | Nur Dokumentation: Fragebögen, für die es bewusst (noch) keine Map gibt. Der Build wertet das Feld nicht aus. |

Die Maps einer Regel muss man nicht ordnen und **ihre `imports` nicht von Hand aufführen**: Der Build liest die
`imports "<url>"`-Zeilen, ordnet sie über `/// url` den Dateien in diesem Ordner zu und kompiliert die benötigten Basis-Maps
(`QuestionnaireResponseToObservationBase`, `SleepQualityBase`) automatisch mit. Basis-Maps stehen daher nie in `rules.json`.

## Mehrfachverwendung

- **Eine Basis-Map für viele:** `at-prenudge-q-to-o-base.map` (Status, Methode, Identifier, `derivedFrom`, Subject, `issued`) wird
  von den meisten Maps importiert, `at-prenudge-sleep-quality-base.map` von drei Schlaf-Maps. Beide werden pro Map mitkompiliert.
- **Ein Fragebogen, mehrere Maps:** `NutritionFruitVegetableQuestionnaire` (Obst- und Gemüseportionen) und
  `WhoQolBrefQuestionnaire` (Scores und Schlafqualität) haben je eine Regel mit zwei Maps. Jede Map erzeugt ihre eigene
  Observation, weil ihr `code` verschieden ist (der Server erkennt wiederholte Läufe an Identifier und `code`).
- **Eine Map, mehrere Fragebögen:** Dieselbe Map darf in mehreren Regeln stehen (oder eine Regel mehrere Fragebögen als Liste
  haben). Sie wird nur einmal kompiliert. Aktuell nutzt das keine Map. In `at-prenudge-stepcount-mapping.map` ist der
  EHIS-PAQ-Zweig auskommentiert, deshalb steht `StepCountEhisPaqQuestionnaire` unter `withoutMap`.
- **Eine Map, mehrere Observations:** `at-prenudge-bmi-q-to-o.map` erzeugt Größe, Gewicht und BMI (Ziel ist dort ein `Bundle`).
  Dafür braucht es keine zusätzliche Regel.

## Neue Map oder neuer Fragebogen

1. Map in diesem Ordner anlegen: `/// url`, `/// name`, `/// status` und, wenn sie die Basis-Map nutzt,
   `imports "https://fhir.hl7.at/prenudge/appdata/r4/StructureMap/QuestionnaireResponseToObservationBase"`.
2. In `rules.json` eine Regel (`id`, `match`, `maps`) ergänzen. Zu einem neuen Fragebogen gehört genau eine Regel. Gibt es
   noch keine Map, den Fragebogen unter `withoutMap` eintragen.
3. Beispiel-`QuestionnaireResponse` im IG (`input/fsh`) anlegen und das Ergebnis prüfen (siehe nächster Abschnitt).
4. Ändern sich `linkId`s oder Antwort-Codes eines Fragebogens, muss die Map mitgezogen werden. Sonst entstehen Observations
   ohne Wert (`dataAbsentReason = unknown`).
5. Commit mit Issue-Nummer, PR wie im IG üblich.

Eine Änderung im IG wirkt auf dem Server erst, wenn das Image des Transform-Service neu gebaut wurde (es holt Maps und
`rules.json` beim Build aus diesem Repository, Standard-Branch `develop`). Im Gitea des HAPI-Repos den Lauf „transform-service“
erneut starten.

## Lokal prüfen

```
pip install malac-hd==1.10.0
cd <hapi-fhir-jpaserver-prenudge>/transform-service
MAPS_DIR=<dieses Repo>/input/maps python compile_maps.py      # prüft rules.json, kompiliert alle Maps nach ./scripts
```

`compile_maps.py` bricht mit Fehler ab bei: fehlender Map-Datei, doppelter oder fehlender Regel-`id`, leerem `maps`/`match`,
nicht auflösbarem `imports`. Es **warnt** bei Maps, die weder in einer Regel noch als Import vorkommen (mit `STRICT=1` ist das ein
Fehler). Ganzer Weg mit Image, auch für noch nicht committete Änderungen:

```
MAPS_DIR=<dieses Repo>/input/maps ./build-image.sh
```

Der Dienst startet dann mit `GET /health` (Anzahl Regeln, IG-Commit) und `GET /rules` (Regeln mit Maps);
`POST /transform` mit einer Beispielantwort liefert ein `Bundle` mit den Observations (`404`: keine Regel passt).

## Hinweis zum IG-Build

`rules.json` und diese Datei sind keine FHIR-Ressourcen. Der IG Publisher probiert jede Datei in `input/maps` zuerst als JSON bzw.
Turtle zu laden und schreibt dafür eine Zeile `Error loading … as JSON` ins Build-Log, bei den `*.map`-Dateien genauso wie bei
`rules.json` („Unable to find resourceType property“). Das ist unkritisch: Ein Testbuild (14.12.2026, `-tx n/a`) mit `rules.json` und
README in diesem Ordner endete mit Exit 0 und denselben QA-Zählern wie der Build davor (`Build Errors: 1 / 3088 / 1`).
