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
Testaukseen käytämme Godotin [GdUnit4](https://github.com/godot-gdunit-labs/gdUnit4) lisäosaa.  
Mallinnukseen käytämme [Blenderiä](https://www.blender.org/)


## Pelaamisen ohjeet

Kun pelin avaa netissä, selaimen näkymää pitää painaa hiiren vasemmalla napilla, jotta se lukittuu pelin ruutuun. Lukituksen saa pois ESC-napilla.

Hiiri - Kameran liikutus  
WASD - Liikkuminen  
E - Nostaminen/Laskeminen/Interact  
F - Kädessä olevan esineen käyttö  
O - ohjeet  

Vetokaapin saa auki ja suljettua painamalla E-näppäintä. Kun se on auki sen saa puoliksi kiinni ja takaisin F-nappia painamalla.
Vaa'an voi taarata osoittamalla isoa sinistä näppäintä ja painamalla E-näppäintä

Pipetin voi nostaa E-näppäimellä. Siihen saa otettua nestettä osoittamalla astiaa, jossa on sitä on ja painamalla F-näppäintä. Samoin pipetillä voi lisätä nestettä astiaan tai pH-paperille painamalla F:ää. PH-paperin väri muuttuu sille tiputetun nesteen pH-arvon mukaan. Lusikka toimii kuten pipetti, mutta vain jauheelle.

Suodatinpaperin voi asettaa suppiloon ja suppilon statiiviin F-näppäimellä.

