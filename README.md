# PreNUDGE FHIR Implementation Guide (IG)

Projekt - https://prenudge.at/
                                                   
## Entwicklungs- und Release-Ablauf

1. Für jede Änderung wird ein Branch von `develop` erstellt und ein Pull Request nach `develop` geöffnet. Nach der Prüfung und erfolgreichem IG-Build wird der Pull Request gemergt.
2. Wenn alle geplanten Änderungen erfolgreich gemergt wurden, wird die IG-Version in `sushi-config.yaml` erhöht und der geprüfte Release-Stand per Pull Request nach `main` gemergt.
3. Der Release-Commit auf `main` wird mit der IG-Version getaggt, das IG-Paket gebaut, archiviert und auf dem FHIR-Server installiert. Anschließend wird Validierung mit Beispielressourcen geprüft.

## Sushi

### Dokumentation

https://fshschool.org/docs/sushi/

## Initialisierung

https://github.com/FHIR/sushi

```
npm install -g fsh-sushi   
```   

Folgende Parameter wurden verwendet

```
sushi init
   
```

## Publisher

### Jekyll auf Windows installieren

https://jekyllrb.com/docs/installation/windows/

https://rubyinstaller.org/downloads/

```
 .\_genonce.bat   
```   

## MaLaC-HD

https://gitlab.com/cdehealth/malac-hd

```
 pip install malac-hd   
```

**Windows:** If `malac-hd` is not found after installation, add the Python Scripts
directory to your `PATH`, e.g. `%LOCALAPPDATA%\Python\pythoncore-x.y-64\Scripts\`.

```
 malac-hd -m .\input\maps\at-prenudge-sleep-quality-base.map -m .\input\maps\at-prenudge-sleep-quality-mapping.map -ti .\fsh-generated\resources\QuestionnaireResponse-sleep-quality-response-satisfied-example.json  -to .\temp\malac-hd\sleep_quality_01.json
```
