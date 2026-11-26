
# UrbanStyle – 3. nädal: A-roll – Müük ja kliendid

**Koostaja:** Kärt  
**Teema:** SQL INNER JOIN  
**Andmebaas:** Supabase / PostgreSQL

## Eesmärk

Ühendada müügitehingud kliendiandmetega ning uurida,
millised kliendid, linnad ja lojaalsustasemed annavad
UrbanStyle'ile suurima müügitulu.

## Andmete ettevalmistamine

Tabelis sales oli 15 234 müügikirjet ja 10 118
unikaalset sale_id väärtust.

Analüüsis kasutati ROW_NUMBER() funktsiooni,
et arvestada iga sale_id kohta ainult ühte kirjet.

Algandmeid ei muudetud.

## A01 – Müük ja kliendid

INNER JOIN abil ühendati sales ja customers
tabelid customer_id alusel.

Tulemusena kuvati 10 näidistehingut koos
kliendi nime, linna ja ostusummaga.

## A02 – TOP 10 klienti

Suurima kogukulutusega kliendid:

| Klient | Oste | Kogusumma |
|---|---:|---:|
| Tiina Pärn | 73 | 27 668,02 € |
| Priit Rand | 76 | 26 286,10 € |
| Kevin Org | 78 | 23 467,13 € |

Suurima kogukulutusega klient oli Tiina Pärn.
TOP 10 seas tegi kõige rohkem oste Kevin Org.

## A03 – Müük linnade kaupa

| Linn | Oste | Ostnud kliente | Müügitulu |
|---|---:|---:|---:|
| Tallinn | 3601 | 1007 | 1 006 252,88 € |
| Tartu | 1764 | 525 | 523 286,64 € |
| Pärnu | 1231 | 276 | 374 005,86 € |

Tallinna kliendid tõid suurima müügitulu.

Arvestatud on kliendi elukohta, mitte
kaupluse või müügitehingu asukohta.

## A04 – Müük lojaalsustasemete järgi

| Lojaalsustase | Oste | Ostnud kliente | Müügitulu |
|---|---:|---:|---:|
| Puudub | 3672 | 1024 | 1 071 805,32 € |
| Hõbe | 2064 | 560 | 593 470,07 € |
| Kuld | 1904 | 491 | 533 601,64 € |
| Pronks | 1490 | 476 | 423 854,75 € |

Suurim müügitulu tuli klientidelt, kellel
puudus märgitud lojaalsustase.

Puuduv lojaalsustase ei tähenda külalisostu.

## Peamised järeldused

1. Tallinn on kõige suurema müügituluga kliendipiirkond.
2. Suurim kogukulutus ja suurim ostude arv ei pruugi
   kuuluda samale kliendile.
3. Lojaalsustasemeta kliendid moodustavad suurima
   müügitulurühma.

## Soovitus Anna Metsa jaoks

Uurida suurima kogukulutusega klientide ostukäitumist
ning kavandada nende hoidmiseks sobivaid pakkumisi.

Pöörata tähelepanu Tallinna kliendibaasile ja uurida,
miks paljudel ostvatel klientidel puudub lojaalsustase.

## Analüüsi piirangud

- INNER JOIN ei hõlma külalisoste, millel puudub customer_id.
- Iga sale_id kohta jäeti alles üks müügikirje;
  enne andmete lõplikku puhastamist tuleb kinnitada,
  et korduvad kirjed on tõepoolest duplikaadid.
- Perioodiväliseid tehinguid ei filtreeritud eraldi.

## SQL-päringud

Kõik neli päringut asuvad failis
[analuus.sql](analuus.sql).
