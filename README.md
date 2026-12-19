# Sekoita ja selvitä

## Demo

[Välidemo syksy 2026](https://drive.proton.me/urls/S0JM6DAFCR#1HIL3JEMqxJp)  
[Loppudemo syksy 2026](https://drive.proton.me/urls/CAKZS433RW#kCHPCrTrICYF)

## Kuvaus

Sekoita ja selvitä tulee olemaan opetuspeli Helsingin yliopiston farmasian tiedekunnan laboratoriotyön opetuksen tueksi. Ohjelma tulee simuloimaan kahden eri liuoksen valmistusprosessin, sekä valmiista yhdisteistä tehtävät johtopäätökset pakohuonepelin muodossa. Peli tulee pyörimään verkossa, jolloin se on mahdollisimman monen saatavilla ja helposti käytettävissä opiskelijoille.

## Linkkejä

[Kehitysympäristön pystytys](Docs/setup.md)  
[Julkaisupalvelin](https://sekoita-ja-selvita.ext.ocp-prod-0.k8s.it.helsinki.fi/)  
[Kehityspalvelin](https://sekoita-ja-selvita-staging.ext.okd-cs-test-0.k8s.cs.helsinki.fi/)  
[Backlog](https://drive.proton.me/urls/ZQD2XHHWKC#GbkSLRRsKr5N)  
[OneNote muistiinpanot](https://helsinkifi-my.sharepoint.com/:o:/g/personal/pisapisa_ad_helsinki_fi/IgCs2YqwUDaNQbAolsbqtTVbAeoCNj4NVOvTqRNLHykcqyU)  
[Definition of Done](Docs/DoD.md)  
[Testaus dokumentit](Docs/Testing)  

## Teknologiat

Käytämme pelin kehitykseen [Godot](https://godotengine.org/) pelimoottoria ja kehitysympäristöä, ohjelmointikielenä käytämme Godotin GDScriptiä.  
Testaukseen käytämme Godotin [GdUnit4](https://github.com/godot-gdunit-labs/gdUnit4) lisäosaa. (Siirryimme pitkälti manuaalitestaamiseen testien epävakauden vuoksi)  
Mallinnukseen käytämme [Blenderiä](https://www.blender.org/)

## Pelaamisen ohjeet

Tällä hetkellä (19.12.2026) pelissä on mahdollista tehdä molemmat oraaliliuokset, sekä valmistaa sokerisiirappi. Liuoksen tila päivittyy, kun siihen lisätään
ohjeistuksen mukainen määrä oikeita ainesosia. Liuoksen tilan näkee kohdistamalla näytön keskipisteen liuokseen.  

Kun pelin avaa netissä, selaimen näkymää pitää painaa hiiren vasemmalla napilla, jotta se lukittuu pelin ruutuun. Lukituksen saa pois ESC-napilla.
Pelin pelaaminen on huomattavasti helpompaa, jos käytössä on hiiri. Touchpadin kanssa liikkuminen toimii heikosti.  

Hiiri - Kameran liikutus (Kun ohjeet on auki niitä voi liikuttaa painamalla hiiren vasenta nappia ja liikuttamalla hiirtä, zoomaus toimii hiiren rullalla)  
WASD - Liikkuminen  
E - Nostaminen/Laskeminen/Interact  
F - Kädessä olevan esineen käyttö 
Q - Vaihda nostetun esineen tilaa (helpottaa esineiden asettamista esim. pöydälle)  
R - Tyhjentää pipetin tai vesikannun, kun se on kädessä  
O - Oraaliliuoksen ohjeet  
I - Sokerisiirapin ohjeet  

Vetokaapin saa auki ja suljettua painamalla E-näppäintä. Kun se on auki sen saa puoliksi kiinni ja takaisin F-nappia painamalla.
Vaa'an voi taarata osoittamalla isoa sinistä näppäintä ja painamalla E-näppäintä

Pipetin voi nostaa E-näppäimellä. Siihen saa otettua nestettä osoittamalla astiaa, jossa on sitä on ja painamalla F-näppäintä. Samoin pipetillä voi lisätä nestettä astiaan tai pH-paperille painamalla F:ää. PH-paperin väri muuttuu sille tiputetun nesteen pH-arvon mukaan. Lusikka toimii kuten pipetti, mutta vain jauheelle.

Purkissa olevia jauheita voi ottaa lusikkaan tai mikrolusikkaan, ja niitä voi lisätä nesteisiin.

Suodatinpaperin voi asettaa suppiloon ja suppilon statiiviin F-näppäimellä. Dekantterilasin voi kiinnittää statiiviin myös F-näppäimellä. Kun statiivissa on
suppilo, suodatinpaperi, sekä dekantterilasi, niin toisesta dekantterista tai kulhosta, joka on kädessä voi kaataa nestettä statiivissa olevaan astiaan painamalla F-näppäintä.

Kulhon voi asettaa lämmityslaitteeseen F-näppäimellä.

Nesteitä, jotka on dekantterilasissa tai kulhossa voi sekoittaa, kun lasisauva on kädessä painamalla F-näppäintä.

## Jatkokehitysideoita

Tässä on listattuna muutama ominaisuus, joita emme ehtineet toteuttaa, mutta koimme, että olisi hyvä tulevaisuudessa lisätä peliin.

- Lisätä hylly, josta pelaaja saa spawnattua kaikkia välineitä maailmaan sen sijaan, että välineet ovat heti aluksi pöydällä.
- Parantaa pelaajalle tulevaa palautetta toiminnoista (esimerkiksi liuoksen vaiheiden muutokset ja muutenkin kaikki muutokset, jota pelaaja tekee näkyy aika huonosti maailmassa)
- Lisätä toiselle liuokselle sakkaaminen
- Lisätä opetuselementtejä esimerkiksi lauseidentäydennys tehtävä, jossa pelaajan tulee selittää, miksi liuokselle tapahtuu niin kuin tapahtuu.
- Lisätä pakohuone-efekti?
