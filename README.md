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

Per defecte, les dades es guarden **al navegador del dispositiu** i l’app funciona sense compte. Pots exportar una còpia externa o, si ho configures expressament, activar la sincronització privada amb Supabase. Les pujades i recuperacions al núvol són manuals.

## Fitxers

| Fitxer | Funció |
|---|---|
| `index.html` | L’app completa |
| `sw.js` | Permet l’ús sense connexió |
| `manifest.json` | Dades per instal·lar-la com a app |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `icon-180.png` | Icones de l’app |
| `sync-supabase.sql` | Taula i polítiques RLS de sincronització opcional |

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

### 4C · Sincronització privada opcional
1. Al projecte Supabase que utilitza l'app, obre **SQL Editor** i executa `sync-supabase.sql`.
2. A Supabase, activa el proveïdor d'autenticació **Email** i configura la confirmació de correu segons les teves preferències.
3. A **Configuració → Sincronització entre dispositius**, crea un compte o inicia sessió.
4. Fes servir **Puja aquest hort i les fotos** per enviar la còpia al núvol, o **Recupera del núvol** per substituir les dades locals per la còpia remota.

La taula `garden_sync` té polítiques RLS: cada compte només pot llegir i modificar la seva pròpia còpia. La sincronització és manual i no fusiona canvis entre dispositius; recuperar del núvol substitueix les dades locals. No s'envia la contrasenya a la base de dades de l'app ni s'activa cap sincronització en segon pla. Les fotografies augmenten la mida de la còpia i el servidor aplica un límit de mida per registre.

**Important:** abans de desplegar aquesta versió, executa el SQL i comprova l'autenticació del projecte Supabase. Si només vols utilitzar l'app localment, pots ignorar completament la sincronització: les funcions locals continuen funcionant sense compte.

El service worker passa a `hort-v9` per forçar la descàrrega de la nova versió. Es mantenen les claus de dades locals (`hort2g:` i `hortidx`), l'estructura dels horts i la compatibilitat PWA.
