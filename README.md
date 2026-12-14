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
- **Pluja:** consulta automàtica de la pluja i la previsió (Open-Meteo), amb opció d’anotar-la a mà. Opcionalment pots activar una **estació XEMA** del Meteocat, que substitueix la pluja i les temperatures per les mesures reals quan hi ha prou lectures.
- **Rotació de cultius:** guarda els cultius retirats i avisa si repeteixes família botànica.
- **Catàleg de cultius:** foto, definició, nom científic, família i dies fins a la collita.
- **Etapa de creixement (GDD):** calcula en quina etapa és cada cultiu a partir de la temperatura acumulada des de la sembra o el trasplantament.
- **Agenda automàtica:** reg, adob i collita dels pròxims 14 dies segons el clima de la zona, amb exportació a calendari (.ics).
- **Alertes:** calor extrema, gelada, pluja forta, risc d’espigolament i moment òptim de collita.
- **Període ideal de plantació:** calendari anual per a cada cultiu, calculat per a la teva ubicació.
- **Plagues i rotació:** tractament ecològic recomanat segons la plaga i la intensitat, i valoració de la rotació amb criteri regeneratiu.
- **Radar comunitari (opcional i anònim):** pots avisar de plagues i de primeres collites per comarca i veure què passa a la teva zona. Sempre et demana confirmació abans d’enviar res i no s’hi envia el nom, la ubicació exacta ni fotos. Només es mostren les plagues amb 3 avisos o més. L’hort demo no hi participa.
- **Incidències i mapa:** apunta les plagues i problemes que detectes (títol, plaga, cultiu, descripció, enllaç de foto i ubicació) i consulta’ls en un mapa. Només les veus tu. Tot es fa des de l’app: no cal anar a cap altre lloc ni crear cap compte.
- **Còpia de seguretat:** exportació i importació de totes les dades dels horts en un fitxer JSON. Les fotos i les incidències no hi van incloses.

## Instal·lació al mòbil

1. Obre l’adreça de l’app amb Chrome.
2. Menú ⋮ → **Instal·la l’aplicació** (o **Afegeix a la pantalla d’inici**).

## Dades i privadesa

Els horts, els cultius, les fotos i la resta de dades es guarden **només al navegador del mòbil**. Fes còpies de tant en tant a **Configuració → Còpia de seguretat → Desa una còpia al mòbil**.

Només hi ha dues funcions que fan servir un servidor (Supabase), totes dues opcionals i sempre amb confirmació prèvia:

- **Radar comunitari:** avisos anònims, sense compte. S’envia el tipus d’avís, la plaga o el cultiu, la intensitat, la comarca i la data. Un cop enviat, un avís no es pot esborrar perquè és anònim.
- **Incidències:** es creen en un **compte anònim** (sense nom ni correu) i es desen amb les coordenades que triïs. Només el teu compte pot veure-les i esborrar-les. Si esborres les dades del navegador, perds l’accés a les incidències anteriors.

En obrir el mapa es descarreguen la llibreria Leaflet i les peces d’[OpenStreetMap](https://www.openstreetmap.org/copyright), de manera que el seu servidor veu la teva adreça IP. La resta de l’app funciona sense connexió un cop carregada.

## Configuració del servidor (per a qui publica l’app)

Això només ho fa qui publica l’app, una sola vegada. Les persones que la fan servir no han de tocar res d’això.

1. Crea un projecte a [Supabase](https://supabase.com) i posa’n la URL i la clau pública (publishable) a la constant `RSERV` d’`index.html`. **No hi posis mai una clau `service_role`.**
2. **Radar:** segueix les passes de `RADAR.md` i executa `radar-supabase.sql`.
3. **Incidències:** executa `incidencies-supabase.sql` i activa **Authentication → Sign In / Providers → Allow anonymous sign-ins**. La taula té RLS activat: cada usuari només accedeix a les seves files.

La clau pública és visible al codi; la seguretat depèn de les polítiques RLS dels fitxers SQL.

## Fitxers

| Fitxer | Funció |
|---|---|
| `index.html` | L’app completa |
| `sw.js` | Permet l’ús sense connexió |
| `manifest.json` | Dades per instal·lar-la com a app |
| `RADAR.md` | Guia per posar en marxa el radar comunitari |
| `radar-supabase.sql` | Taula, polítiques i funció del radar |
| `incidencies-supabase.sql` | Taula `incidencies` amb RLS |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `icon-180.png` | Icones de l’app |

## Crèdits

- Previsió, pluja i clima històric: [Open-Meteo](https://open-meteo.com)
- Estació meteorològica opcional: [XEMA, Meteocat](https://www.meteo.cat) (dades obertes de la Generalitat de Catalunya)
- Fotos dels cultius: [Viquipèdia](https://ca.wikipedia.org)
- Mapa: [Leaflet](https://leafletjs.com) i © [col·laboradors d’OpenStreetMap](https://www.openstreetmap.org/copyright)
- Servidor del radar i de les incidències: [Supabase](https://supabase.com)
