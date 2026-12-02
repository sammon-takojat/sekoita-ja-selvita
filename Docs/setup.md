## Kehitysympäristön pystytys

1. Asenna koneellesi [git](https://github.com/git-guides/install-git), [Docker](https://docs.docker.com/engine/install/) ja [OpenShift CLI](https://docs.okd.io/4.20/cli_reference/openshift_cli/getting-started-cli.html). 
2. Varmista, että sinut on lisätty sammon-takojien GitHub-organisaatioon, ja että organisaatiolla on käytössä oleva Docker Hub -tili, johon sinulla on pääsy, ja projekti on lisätty sinne.
3. Päivitä tarvittaessa Docker Hub -tilin tunnisteet etärepositorion asetutuksiin, Secrets and variables -> Actions -> Secrets -> Repository secrets ja Secrets and variables -> Actions -> Variables -> Repository variables.
4. Seuraavaksi kloonaa projektin repositorio haluamaasi hakemistoon koneellasi. Löydät siihen ohjeet [täältä](https://github.com/git-guides/git-clone).
5. Jos pelillä on valmiit käytössä olevat kehitys- ja julkaisupalvelimet, varmista, että sinut on lisätty niiden ylläpitäjäksi. Kirjoittamisen hetkellä projekti pyörii Tietojenkäsittelytieteen osaston [OKD-klusterilla](https://console-openshift-console.apps.okd-cs-test-0.k8s.cs.helsinki.fi/). Jos projektia ei ole pystytetty OKD-klusterille, luo palvelut seuraavasti aikaisemmin asentamasi OpenShift CLI:n komentoriviltä repositorion juurihakemistossa:
   *Varmista, että repositorion .github/workflows-hakemistossa deploy-release.yaml ja deploy-staging.yaml -tiedostoissa on määritelty kirjautuminen Docker Hub -tilille sekä julkaisulle ja kehitykselle polut projektiin tilillä. Nämä määritellään nimikkeiden Login to Docker Hub ja Build and push Docker image avulla, jotka löytyvät jobs -> release -> steps alta.
   *Varmista, että projektin WebDeploy/manifests/registry/imagestream.yaml-tiedoston staging- ja release tägien from-käsitteen name-arvot osoittavat organisaation Docker Hub -tilin projektiin samaan tapaa kuin alla:
   <picture>
   <img width="797" height="914" alt="image" src="https://github.com/user-attachments/assets/b3fb623e-8800-4fd0-824a-9228d99aa0b9" />
   <picture>
   *
   *Kirjaudu asiakasohjelmaan kirjautumiskäskyllä, jonka saat [OKD-tililtäsi]https://console-openshift-console.apps.okd-cs-test-0.k8s.cs.helsinki.fi/) OKD:n selainkäyttäliittymän kautta.
   *Kirjauduttuasi luo resurssit antamalla komennot:
   ```
   oc apply -k WebDeploy/manifests/registry
   oc apply -k WebDeploy/manifests/overlays/staging
   oc apply -k WebDeploy/manifests/overlays/production
   ```
   *Komennot luovat palvelut projektin WebDeploy-hakemiston tiedostojen pohjalta.
