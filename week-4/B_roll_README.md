
# UrbanStyle – Nädal 4 – B-roll

## Kliendigruppide analüüs (Customer Segmentation)

**Koostaja:** Kärt  
**Andmebaas:** Supabase / PostgreSQL  
**Teema:** SQL agregatsioon ja kliendisegmentide analüüs

## Eesmärk

Jagada kliendid kogukulutuse põhjal segmentidesse,
leida suurima ostuväärtusega kliendid ning analüüsida
kliendigruppide mõju ettevõtte müügitulule.

Tulemuste põhjal koostada ärilised soovitused
Annale ja Kristile.

## Segmendipiiride määramine

Segmendipiiride valimisel lähtusin klientide
tegelikust kulutuste jaotusest.

| Näitaja | Tulemus |
|---|---:|
| Analüüsitud kliente | 2551 |
| Minimaalne kogukulutus | -1354,47 € |
| Keskmine kogukulutus | 1028,12 € |
| Mediaan | 760,31 € |
| 75. protsentiil | 1275,27 € |
| 90. protsentiil | 1855,50 € |
| Maksimaalne kogukulutus | 27 668,02 € |

Keskmine kogukulutus on mediaanist kõrgem,
mis viitab suure ostuväärtusega klientide mõjule
üldisele keskmisele.

Keskmise ja 90. protsentiili põhjal valisin
ümardatud segmendipiirid.

| Segment | Kogukulutus |
|---|---|
| VIP | Üle 2000 € |
| Regular | Üle 1000 kuni 2000 € |
| Uus | Kuni 1000 € |

## SQL-päringud

| Päring | Kirjeldus |
|---|---|
| B00 | Segmendipiiride statistiline analüüs |
| B01 | Klientide segmenteerimine CTE ja CASE WHEN abil |
| B02 | TOP 10 klienti – GROUP BY ja HAVING |
| B03 | Segmentide koondstatistika |
| B03-2 | VIP-kliendid linnade kaupa |
| B04 | Klientide järjestamine linnades RANK() abil |
| B05 | Negatiivsete müügisummade kontroll |

Kõik seitse SQL-päringut asuvad failis
[week4_customers_aggregation.sql](individual/week4_customers_aggregation.sql).

## Peamised tulemused

- Analüüsitud kliente: 2551
- Müügikirjeid kokku: 9130
- Kogukäive: 2 622 731,78 €
- Keskmine kogukulutus kliendi kohta: 1028,12 €

### Kliendisegmentide võrdlus

| Näitaja | VIP | Regular | Uus |
|---|---:|---:|---:|
| Klientide arv | 206 | 730 | 1615 |
| Klientide osakaal | 8,08% | 28,62% | 63,31% |
| Müügikirjeid | 2214 | 3062 | 3854 |
| Kogukäive (€) | 819 647,87 | 1 008 016,56 | 795 067,35 |
| Käibe osakaal | 31,25% | 38,43% | 30,31% |
| Keskmine kogukulutus (€) | 3978,87 | 1380,84 | 492,30 |
| Keskmine müügikirjete arv | 10,75 | 4,19 | 2,39 |

Osakaalud on ümardatud kahe komakohani.

## TOP-kliendid

B02 päringus leidsin HAVING-tingimuse abil
kümme suurima kogukulutusega klienti,
kellel on vähemalt kaks müügikirjet.

Suurima kogukulutusega klient on Tiina Pärn
Tartust:

- Kogukulutus: 27 668,02 €
- Müügikirjete arv: 73
- Keskmine müügikirje väärtus: 379,01 €

## VIP-kliendid linnade kaupa

| Linn | VIP-kliente |
|---|---:|
| Tallinn | 71 |
| Tartu | 42 |
| Pärnu | 31 |
| Narva | 10 |
| Viljandi | 9 |
| Haapsalu | 8 |
| Rakvere | 8 |
| Kuressaare | 6 |
| Võru | 6 |
| Paide | 5 |
| Valga | 5 |
| Jõhvi | 5 |
| **Kokku** | **206** |

Tallinnas, Tartus ja Pärnus asub kokku
144 VIP-klienti ehk ligikaudu 70% kõigist
VIP-klientidest.

Pärnu VIP-klientide keskmine kogukulutus
on 5814,91 €, mis ületab Tallinna ja Tartu
VIP-klientide keskmist.

Jõhvis on keskmine kogukulutus veelgi kõrgem
(5964,49 €), kuid seal on ainult viis VIP-klienti.
Seetõttu tuleb selle tulemuse üldistamisel
olla ettevaatlik.

## Edasijõudnute lisaülesanne – RANK()

Kasutasin RANK() aknafunktsiooni klientide
järjestamiseks iga linna sees kogukulutuse alusel.

PARTITION BY city võimaldab alustada järjestamist
igas linnas uuesti.

Tulemust saab kasutada linnapõhiste
VIP-kampaaniate kavandamiseks.

## Suurim üllatus

Vaid 8,08% analüüsitud klientidest toovad
31,25% analüüsitud müügitulust.

Keskmine VIP-klient kulutab ligikaudu kaheksa
korda rohkem kui Uus-segmendi klient.

Samas annab suurima kogukäibe hoopis
Regular-segment (38,43%).

Uus-segment moodustab 63,31% klientidest,
kuid annab ainult 30,31% müügitulust.
See võib viidata kordusostude kasvatamise
potentsiaalile.

## Soovitus Annale

### VIP – HOIA

Pakkuda personaalseid pakkumisi,
kliendieeliseid ja lojaalsusprogrammi hüvesid,
et hoida kõrge ostuväärtusega kliente.

### Regular – KASVATA

Suunata klientidele järgmise ostu pakkumisi,
et suurendada nende ostuväärtust ja motiveerida
neid VIP-segmenti liikuma.

### Uus – AKTIVEERI

Kasutada kordusostukampaaniaid ning
personaalseid tootesoovitusi, et suurendada
klientide ostuaktiivsust.

Geograafiliselt võiks VIP-klientidele suunatud
kampaaniate puhul keskenduda Tallinnale,
Tartule ja Pärnule.

## Soovitus Kristile

Jälgida regulaarselt järgmisi näitajaid:

- Klientide arv ja osakaal segmentides
- Segmentide müügitulu ja käibe osakaal
- Keskmine kogukulutus kliendi kohta
- Keskmine müügikirjete arv
- Klientide liikumine segmentide vahel

Segmentide muutumise jälgimiseks tuleks
tulemusi võrrelda eri ajaperioodide lõikes.

## Andmekvaliteedi kontroll

B05 päringuga kontrollisin negatiivsete
müügisummade esinemist.

| Näitaja | Tulemus |
|---|---:|
| Analüüsitud kliente | 2551 |
| Negatiivsete müügikirjetega kliente | 164 |
| Negatiivseid müügikirjeid | 180 |
| Negatiivse kogukäibega kliente | 30 |
| Nullkäibega kliente | 0 |
| Negatiivse kogukäibega klientide koondsumma | -8771,51 € |

Negatiivseid summasid ei eemaldatud,
sest need võivad kajastada tegelikke tagastusi.

Negatiivse kogukäibega kliendid kuuluvad
praeguse segmenteerimisloogika järgi
Uus-segmenti. Enne neile kampaaniate
suunamist tuleks kontrollida negatiivsete
summade põhjuseid.

## Analüüsi piirangud

- INNER JOIN hõlmab ainult klientidega seotud
  müügikirjeid.
- Külalisostud ja ostudeta kliendid ei kuulu
  analüüsi.
- Iga sale_id kohta arvestati ainult ühte,
  väikseima id-ga müügikirjet.
- Tellimuste arv tähendab analüüsis
  deduplitseeritud müügikirjete arvu.
- Eraldi perioodifiltrit ei rakendatud.
- Negatiivseid müügisummasid ei eemaldatud.
- Uus-segment tähistab madalama kogukulutusega
  kliente, mitte tingimata hiljuti registreerunuid.
- VIP-segment põhineb kogukulutusel ega tähenda
  olemasolevat lojaalsusprogrammi taset.
- Müügitulu ei võrdu kasumiga.
- Segmendipiirid on analüütiline valik ning
  nende muutmine mõjutab tulemusi.

## Puuduvad andmed

Täpsemate turundusotsuste tegemiseks oleks
vaja järgmisi lisaandmeid:

- Kliendirahulolu
- Kampaaniate tegelikud kulud
- Tagastuste põhjused
- Klientide eelistused ja ostumotivatsioon
- Kampaaniate mõju kordusostudele

## Kasutatud SQL-tehnikad

- WITH ehk CTE
- INNER JOIN
- GROUP BY
- HAVING
- CASE WHEN
- COUNT()
- SUM()
- AVG()
- MIN() ja MAX()
- PERCENTILE_CONT()
- ROW_NUMBER()
- RANK()
- PARTITION BY
- FILTER
- ROUND()
- NULLIF()

## AI kasutamine

Kasutasin ChatGPT-d SQL-päringute koostamisel,
segmendipiiride valiku põhjendamisel,
SQL-funktsioonide selgitamisel, tulemuste
tõlgendamisel ning graafikute ja esitluse
koostamisel.

Käivitasin SQL-päringud Supabase'is ning
kontrollisin tegelikke tulemusi.

Võrdlesin klientide arvu, müügikirjete arvu
ja kogukäivet eelmise nädala analüüsiga ning
kontrollisin segmentide koondsummade vastavust.

AI abil koostatud ärilisi soovitusi käsitlesin
analüüsi põhjal tehtud ettepanekutena,
mitte tõendatud kampaaniatulemustena.

## Kokkuvõte

UrbanStyle'i kliendisegmentide analüüs näitab,
et ettevõtte müügitulu kujunemisel on oluline
roll nii kõrge ostuväärtusega VIP-klientidel
kui ka Regular-segmendil.

VIP-klientide hoidmine, Regular-klientide
ostuväärtuse kasvatamine ning Uus-segmendi
kordusostude soodustamine võiksid olla
edasise turundusstrateegia põhisuunad.

**VIP – HOIA | Regular – KASVATA | Uus – AKTIVEERI**

