UrbanStyle – 2. nädal: D-roll – Ristvalideerimine

Roll: D – Ristvalideerimine
Koostaja: Kärt
Andmebaas: Supabase / PostgreSQL

Eesmärk

Kontrollida, kas müügitehingud on seotud olemasolevate klientide ja toodetega ning kui palju leidub kliente ja tooteid, millel puuduvad seotud müügikirjed.

SQL-kontrollide tulemused

Kontroll

Tulemus

D01 – Olematutele klientidele viitavad müügikirjed

0

D02 – Olematutele toodetele viitavad müügikirjed

0

D03 – Müügikirjeteta kliendid

462 klienti ehk 15,3% 3020 kliendist

D04 – Müügikirjeteta tooted

12 toodet ehk 3,3% 362 tootest

D05 – Müügikirjeteta toodete nimekiri

12 tootekirjet

D07 – Müügikirjeteta toodete seos duplikaatidega

12 vastet

Peamine leid

Müügitehingutes ei leitud viiteid olematutele klientidele ega toodetele. Kontrollid käsitlesid olemasolevaid ehk mittetühje kliendi- ja toote ID-sid.

Kõigil 12 müügikirjeta tootekirjel on samanimeline teine tootekirje, mille ID-ga on seotud müügitehingud. See viitab võimalikule tootekataloogi dubleerimise probleemile.

Samanimeline toode ei pruugi siiski automaatselt tähendada identset toodet.

Soovitus ettevõttele

Selgitada 462 kliendi puuduvate müügiseoste põhjuseid ning kontrollida dubleeritud tootekirjeid. Enne kirjete ühendamist tuleb võrrelda tooteandmeid ja säilitada õiged müügiseosed.

Osakondade sild

Kontrollisin G2 „Kliendid-Turundus“ meeskonna jagatud SQL-päringut e-posti aadresside kohta.

Näitaja

G2 meeskond

Minu andmebaas

Täidetud e-posti kirjed

2770

2640

Unikaalsed e-posti aadressid

2640

2640

Unikaalsete e-posti aadresside arv kattus. Täidetud kirjete arv erines 130 võrra.

Minu andmebaasis oli 3020 kliendikirjet, algandmetes 3150. Erinevus võib tuleneda andmete erinevast puhastamisjärgust, kuid selle täpne põhjus vajab täiendavat kinnitamist.

Kasutatud SQL

Kõik kontrollpäringud on failis ristvalideerimine.sql.

SQL-päringud ei muuda andmebaasi algandmeid.
