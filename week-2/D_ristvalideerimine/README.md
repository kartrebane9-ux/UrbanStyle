
# UrbanStyle – 2. nädal: D-roll – Ristvalideerimine

**Koostaja:** Kärt  
**Andmebaas:** Supabase / PostgreSQL

## Eesmärk

Kontrollida müügitehingute seoseid klientide ja toodetega ning leida kliendid ja tooted, millel puuduvad müügikirjed.

## SQL-kontrollide tulemused

| Kontroll | Tulemus |
|---|---|
| D01 – Olematud kliendiviited | 0 |
| D02 – Olematud tooteviited | 0 |
| D03 – Müügikirjeteta kliendid | 462 (15,3%) |
| D04 – Müügikirjeteta tooted | 12 (3,3%) |
| D05 – Müügita toodete nimekiri | 12 kirjet |
| D07 – Seos korduvate tootenimedega | 12 vastet |

## Peamine leid

Müügitehingutes ei leitud viiteid olematutele klientidele ega toodetele. Kontrollid ei hõlmanud puuduvaid ehk NULL-väärtusega viiteid.

Kõigil 12 müügikirjeta tootekirjel on samanimeline teine tootekirje, mille ID-ga on seotud müügitehingud.

See viitab võimalikule tootekataloogi dubleerimise probleemile.

## Soovitus ettevõttele

Selgitada 462 kliendi puuduvate müügiseoste põhjuseid ning kontrollida dubleeritud tootekirjeid.

Enne kirjete ühendamist tuleb kinnitada toodete vastavus ja säilitada õiged müügiseosed.

## Osakondade sild

Kontrollisin G2 „Kliendid-Turundus“ meeskonna e-posti aadresside SQL-päringut.

| Näitaja | G2 meeskond | Minu andmebaas |
|---|---:|---:|
| Täidetud e-posti kirjed | 2770 | 2640 |
| Unikaalsed e-posti aadressid | 2640 | 2640 |

Unikaalsete aadresside arv kattus. Täidetud kirjete arv erines 130 võrra.

Minu andmebaasis oli 3020 kliendikirjet, algandmetes 3150. Erinevus võib tuleneda andmete erinevast puhastamisjärgust.

## SQL-päringud

Kõik kontrollpäringud asuvad failis [ristvalideerimine.sql](ristvalideerimine.sql).

Päringud ei muuda algandmeid.

