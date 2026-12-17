# 🌱 El meu hort

App personal per al mòbil per gestionar l’hort: croquis dels bancals, cultius, regs, tractaments, pluja i collites. Funciona com una app instal·lable (PWA) i, un cop carregada, també **sense connexió**.

## Què fa

- **Croquis a escala:** dibuixa els bancals dins de l’hort, amb les dimensions en metres. S’arrosseguen per moure’ls i es poden canviar de mida.
- **Cultius per bancal:** més de 150 cultius, entre hortalisses i **plantes aromàtiques i medicinals** (menta, romaní, farigola, camamilla, calèndula…), cadascun amb la data de sembra o marcat com a "vull plantar". Es poden barrejar diversos cultius al mateix bancal.
- **Aromàtiques i medicinals:** al catàleg hi ha un filtre propi, amb els usos tradicionals de cada planta i les precaucions importants. La informació és orientativa i no substitueix el consell d’un professional sanitari.
- **Simbiosi:** indica si la combinació de cultius és molt bona, bona, neutra o convé evitar-la.
- **Pantalla "Avui" i "Cel":** el temps amb una escena animada (sol, núvols, pluja, neu, tempesta, boira, nit), previsió amb icones pròpies i la fase de la lluna.
- **Diversos horts i hort demo:** pots tenir més d’un hort i canviar-hi tocant el nom de dalt de tot. En obrir l’app per primera vegada hi ha una guia i un hort demo amb una guia pas a pas.
- **Diari de fotos i diagnòstic guiat:** fotos del bancal desades al mòbil (comprimides) per comparar l’evolució, i un diagnòstic de plagues a partir del que veus.
- **Collita i aigua:** balanç de collita per cultiu i per m², i estimació de l’aigua estalviada.
- **Varietats locals i banc de llavors:** varietats tradicionals catalanes, amb registre de llavor pròpia i germinació.
- **Alt contrast** per al sol de ple dia i **recordatori mensual** de la còpia de seguretat.
- **Planificador per quadres:** cada bancal es veu des de dalt amb com a màxim 3 quadres d’amplada, amb la vista «Tot el bancal» o «Detall»; hi assignes cultius i l’app calcula les plantes que hi caben amb el marc de plantació.
- **Collites:** calcula automàticament quan collir cada cultiu a partir de la data de sembra.
- **Regs i tractaments:** historial per bancal, botó "Regar tot" i avís 💧! quan un bancal necessita aigua.
- **Pluja:** consulta automàtica de la pluja i la previsió (Open-Meteo), amb opció d’anotar-la a mà.
- **Rotació de cultius:** guarda els cultius retirats i avisa si repeteixes família botànica.
- **Catàleg de cultius:** foto, definició, nom científic, família i dies fins a la collita.
- **Etapa de creixement (GDD):** calcula en quina etapa és cada cultiu a partir de la temperatura acumulada des de la sembra o el trasplantament.
- **Agenda automàtica:** reg, adob i collita dels pròxims 14 dies segons el clima de la zona, amb exportació a calendari (.ics).
- **Alertes:** calor extrema, gelada, pluja forta, risc d’espigolament i moment òptim de collita.
- **Període ideal de plantació:** calendari anual per a cada cultiu, calculat per a la teva ubicació.
- **Plagues i rotació:** tractament ecològic recomanat segons la plaga i la intensitat, i valoració de la rotació amb criteri regeneratiu.
- **Còpia de seguretat:** exportació i importació de totes les dades en un fitxer JSON.

## Millores UX (fase 3)

La fase 3 manté l’estètica botànica —colors terra, verds i tipografia editorial— i hi incorpora una jerarquia més contemporània, controls més clars i més espai visual.

- **Avui:** centre de comandament amb accés directe a tasques, alertes i bancals. Les alertes tenen sempre un espai propi, també quan no n’hi ha cap d’activa.
- **Hort:** croquis i dades de bancals preservats, amb llegenda visual diferenciada per bancals en collita, en creixement i lliures.
- **Cultius:** es pot afegir un cultiu directament des de la seva fitxa, triant bancal, origen (llavor o plàntula) i data, o deixar-lo com a pendent de plantar.
- **Accions ràpides:** botó persistent per registrar reg, adob, tractament o collita des de qualsevol secció.
- **Agenda:** secció pròpia a la navegació amb filtres d’avui, 7 dies i 14 dies, registre de tasques completades i exportació `.ics`.
- **Accessibilitat:** navegació identificada, focus visible, àrees tàctils àmplies i estat anunciat per a tecnologies d’assistència.
- **Còpies de seguretat:** es conserva el mecanisme de recordatori existent i l’exportació/importació JSON.

La memòria cau del service worker s’ha incrementat a `hort-v8` perquè els dispositius descarreguin la nova interfície. Es mantenen les claus de `localStorage`, el format de còpia de seguretat, el manifest PWA i el funcionament offline.

## Instal·lació al mòbil

1. Obre l’adreça de l’app amb Chrome.
2. Menú ⋮ → **Instal·la l’aplicació** (o **Afegeix a la pantalla d’inici**).

## Dades i privadesa

Per defecte, les dades es guarden **al navegador del dispositiu** i l’app funciona sense compte. També pots sincronitzar-les manualment amb Supabase mitjançant una identitat anònima, sense registre ni dades personals; per recuperar-les en un altre dispositiu necessites el codi secret.

## Fitxers

| Fitxer | Funció |
|---|---|
| `index.html` | L’app completa |
| `sw.js` | Permet l’ús sense connexió |
| `manifest.json` | Dades per instal·lar-la com a app |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `icon-180.png` | Icones de l’app |
| `sync-supabase.sql` | Taula, hash del codi i polítiques RLS de sincronització anònima |

## Crèdits

- Previsió, pluja i clima històric: [Open-Meteo](https://open-meteo.com)
- Fotos dels cultius: [Viquipèdia](https://ca.wikipedia.org)

## Fase 4 — Protecció, assistent i sincronització

### 4A · Quadern i protecció de dades
- L'app desa automàticament fins a 8 versions anteriors de cada hort al mateix dispositiu. Es poden consultar i recuperar des de **Configuració → Còpia de seguretat → Historial i recuperació**.
- Les còpies JSON són ara de versió 4 i inclouen tots els horts, els registres i les fotografies comprimides del diari fotogràfic (IndexedDB). Les còpies anteriors de versió 3 continuen sent importables.
- La recuperació d'una còpia completa restaura també les fotografies. Les versions automàtiques són locals i no substitueixen una còpia externa.

### 4B · Assistent agronòmic
- A la pantalla **Avui** hi ha un assistent que resumeix avisos meteorològics, necessitat de revisar el reg, associacions desfavorables, collites segons GDD i mancances de dades climàtiques.
- Les pistes són orientatives i depenen de les dades que s'hagin registrat. No són un diagnòstic fitosanitari ni substitueixen l'observació directa de les plantes.

### 4C · Sincronització anònima entre dispositius (fase 5)
- No cal crear cap compte, introduir correu ni contrasenya. En prémer la pujada, l’app crea una identitat anònima de Supabase al dispositiu.
- La primera pujada genera un codi secret de recuperació. Cal desar-lo fora del mòbil; serveix per traslladar l’hort a un altre dispositiu o navegador.
- En el dispositiu nou, es crea una identitat anònima i s’introdueix el codi. La funció `recover-garden` valida la sessió i el hash del codi i transfereix la còpia a la nova identitat.
- El codi no es desa en clar al servidor: només s’hi desa el seu hash SHA-256. El codi té 192 bits d’entropia i s’ha de tractar com una clau privada.
- La recuperació substitueix les dades locals i transfereix la còpia remota a la identitat anònima del dispositiu nou. Es manté el mateix codi perquè es pugui tornar a traslladar l’hort.
- La sincronització és manual i no fusiona canvis. Les fotografies formen part del JSON de còpia i estan subjectes al límit de mida del registre.

**Configuració de Supabase abans de publicar:**
1. A Authentication → Sign In / Providers, activa **Allow anonymous sign-ins**.
2. Executa `sync-supabase.sql` al SQL Editor (actualitza la taula existent sense esborrar dades).
3. Desplega la funció Edge `recover-garden` amb verificació JWT activada. Aquesta versió ja s’ha desplegat al projecte Supabase associat a l’app.

**Important:** si l’usuari perd el codi, esborra les dades del navegador abans de guardar-lo o canvia de dispositiu sense tenir-lo, no hi ha cap mecanisme per identificar-lo ni recuperar-ne la còpia. Recomana guardar-lo en un gestor de contrasenyes o en una còpia impresa segura.

El service worker passa a `hort-v10` per forçar la descàrrega de la nova versió. Es mantenen les claus de dades locals (`hort2g:` i `hortidx`), l’estructura dels horts i la compatibilitat PWA.


## Actualització — retirada de cultius i croquis

- En retirar un cultiu perquè ha mort o perquè ja no es manté al bancal, l'app informa de quants quadres del croquis hi ha assignats.
- Si confirmes la retirada, aquests quadres s'alliberen automàticament i el croquis queda sincronitzat amb els cultius actius.
- En marcar una collita com a última, es demana la mateixa confirmació abans de retirar la planta.
- Una collita normal (quan la planta continua viva) no modifica el croquis.
- La memòria cau PWA s'ha actualitzat a `hort-v11`.

## Fase 6 — preparació de fonts meteorològiques (XEMA + Open-Meteo)

A Configuració > Font de dades meteorològiques es pot desar la preferència entre Open-Meteo, mode combinat o només XEMA. En aquesta entrega, Open-Meteo continua sent la font operativa; les opcions XEMA queden preparades però marcades com a pendents d'activació fins que es configuri la clau API del Meteocat al servidor.

**Seguretat de la clau:** no s'ha d'introduir ni desar al navegador, al localStorage ni al codi JavaScript. Quan es rebi, s'ha de configurar a Supabase Dashboard > Edge Functions > Secrets amb el nom `METEOCAT_API_KEY`. La integració final haurà de consultar Meteocat des d'una Edge Function, amb autenticació de l'usuari, memòria cau i límits de consulta; el navegador només rebrà les dades meteorològiques ja processades. No s'ha desplegat encara cap proxy XEMA ni s'ha fet cap petició autenticada perquè la clau encara no està disponible.

La preferència de font es desa localment per dispositiu i no modifica les dades històriques de pluja ni els registres de l'hort.


## Fase 6 — preparació de fonts meteorològiques (XEMA + Open-Meteo)

A Configuració > Font de dades meteorològiques es pot desar la preferència entre Open-Meteo, mode combinat o només XEMA. En aquesta entrega, Open-Meteo continua sent la font operativa; les opcions XEMA queden preparades però marcades com a pendents d'activació fins que es configuri la clau API del Meteocat al servidor.

**Seguretat de la clau:** no s'ha d'introduir ni desar al navegador, al localStorage ni al codi JavaScript. Quan es rebi, s'ha de configurar a Supabase Dashboard > Edge Function Secrets amb el nom `METEOCAT_API_KEY`. La integració final haurà de consultar Meteocat des d'una Edge Function, amb autenticació de l'usuari, memòria cau i límits de consulta; el navegador només rebrà les dades meteorològiques ja processades. No s'ha desplegat encara cap proxy XEMA ni s'ha fet cap petició autenticada perquè la clau encara no està disponible.

La preferència de font es desa localment per dispositiu i no modifica les dades històriques de pluja ni els registres de l'hort.


## Fase 6 — Integració meteorològica XEMA + Open-Meteo

- La PWA manté Open-Meteo per a la previsió, la pluja diària i com a font alternativa.
- S'ha desplegat a Supabase la Edge Function `meteocat-xema`, amb verificació JWT activada. La clau de Meteocat s'utilitza exclusivament al servidor i no forma part del JavaScript de la PWA.
- La funció consulta les estacions XEMA operatives, selecciona la més propera a les coordenades de l'hort i obté les últimes observacions disponibles de temperatura, humitat relativa, precipitació i velocitat del vent, segons les variables que ofereixi l'estació.
- La funció manté una memòria cau en memòria de 10 minuts per reduir consultes repetides. La disponibilitat d'aquesta memòria cau depèn de la instància Edge activa.
- A **Configuració → Font de dades meteorològiques** es pot triar Open-Meteo o el mode combinat. En mode XEMA, les observacions són de Meteocat i la previsió continua sent d'Open-Meteo, perquè la XEMA és una xarxa d'observació, no una font de previsió.
- Si no hi ha estació propera, la consulta falla o no hi ha dades, l'app conserva Open-Meteo i mostra l'avís corresponent.
- La funció exigeix una sessió Supabase vàlida. L'accés anònim de Supabase ha d'estar activat perquè l'app pugui obtenir-la sense que l'usuari es registri.

**Nota de credencials:** la clau s'ha incorporat al codi de la funció Edge del projecte Supabase, mai al codi client. Això evita exposar-la als usuaris de la PWA, però els membres amb permisos per consultar el codi de les funcions del projecte poden veure-la. Per a una gestió de credencials més estricta, cal traslladar-la a `METEOCAT_API_KEY` dins de *Edge Function Secrets* i llegir-la amb `Deno.env.get('METEOCAT_API_KEY')`.

**Validació:** el desplegament de `meteocat-xema` a Supabase ha retornat estat `ACTIVE` i `verify_jwt=true`. S'ha comprovat la sintaxi JavaScript de la PWA i la integritat del paquet. No s'ha pogut fer una petició de xarxa de prova des d'aquest entorn; cal validar la primera consulta real des del mòbil amb una ubicació d'hort a Catalunya.
