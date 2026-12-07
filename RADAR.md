# Radar comunitari: com activar-lo

> **Aquest desplegament ja té el servidor integrat.** L'adreça del projecte
> Supabase «Radar Hort» i la clau publicable ja venen dins del codi de
> l'app (`index.html`, constant `RSERV`), així que els usuaris no han de
> configurar res. Els passos 1–6 següents només calen si es vol muntar un
> servidor nou des de zero.

El radar permet que les persones que ho vulguin avisin, **de manera anònima**, quan detecten una plaga o fan la primera collita d’un cultiu a la seva comarca, i que tothom vegi què passa als voltants.

Una app que només viu al mòbil no pot compartir res amb ningú, així que cal **un petit servidor**. Aquí fem servir Supabase, que és gratuït per a un ús com aquest i es munta des d’una pàgina web, sense instal·lar res.

## Passos (uns 15 minuts)

1. Crea un compte gratuït a **supabase.com**.
2. Toca **New project**. Posa-li un nom (per exemple `radar-hort`), inventa’t una contrasenya (guarda-la) i tria una regió d’Europa. Espera uns minuts mentre es crea.
3. Al menú de l’esquerra, entra a **SQL Editor** → **New query**.
4. Obre el fitxer `radar-supabase.sql`, **copia tot el text**, enganxa’l a l’editor i prem **Run**. Ha de sortir "Success".
5. Ves a **Project Settings** → **API** i copia dues coses: el **Project URL** i la clau **anon public**.
6. A l’app: **Configuració** → **Radar comunitari** → desplega **Administrador: servidor del radar**. Enganxa l’adreça i la clau i toca **Desa i prova la connexió**. Ha de dir "Connexió correcta".

Perquè totes les persones que usin l’app tinguin el radar sense haver de fer res, l’adreça i la clau s’han d’incorporar al codi de l’app. Són públiques per disseny: la seguretat no depèn d’amagar-les, sinó de les regles de l’SQL. Es pot fer en un pas.

## Proves de seguretat (opcional)

Substitueix `URL` i `CLAU` pels teus valors. Obre un terminal o demana a algú de confiança que ho executi.

```
# 1) Enviar un avís: ha de funcionar (resposta 201)
curl -i -X POST "URL/rest/v1/reports" -H "apikey: CLAU" -H "Authorization: Bearer CLAU" \
  -H "Content-Type: application/json" -H "Prefer: return=minimal" \
  -d '{"kind":"plaga","comarca":"Gironès","pest":"Míldiu","sev":1,"obs_date":"2026-12-01"}'

# 2) Llegir la taula directament: ha de FALLAR (401 o 403)
curl -i "URL/rest/v1/reports?select=*" -H "apikey: CLAU" -H "Authorization: Bearer CLAU"

# 3) Consultar el resum: ha de funcionar
curl -i -X POST "URL/rest/v1/rpc/radar" -H "apikey: CLAU" -H "Authorization: Bearer CLAU" \
  -H "Content-Type: application/json" -d '{"p_days":14}'
```

Si la prova 2 et deixa veure dades, **no activis el radar** fins que es corregeixi.

## Què es guarda i què no

- **Es guarda:** tipus d’avís (plaga o primera collita), nom de la plaga o del cultiu, intensitat, comarca i data.
- **No es guarda:** nom, correu, identificador de persona o de dispositiu, ubicació exacta ni fotos.
- Els avisos són anònims, per tant **no es poden esborrar un cop enviats**. L’app ho diu abans d’enviar.
- La participació és opcional i l’app sempre demana confirmació abans d’enviar cada avís.
- Els serveis d’allotjament poden registrar l’adreça IP de les connexions als seus registres tècnics durant un temps. Convé revisar-ho a la configuració de Supabase i informar-ne en un text de privadesa.

## Límits que cal conèixer

- **Falsos avisos.** No hi ha moderació. Per reduir-los, una plaga només es mostra quan hi ha **3 avisos o més** a la mateixa comarca, i hi ha límits d’avisos per minut i per hora. Això no atura un abús decidit.
- **Cobertura.** Perquè el radar sigui útil cal que hi participi prou gent a cada comarca.
- **Mapa.** Ara es mostra una llista per comarca. Un mapa visual necessita els contorns de les comarques i es pot afegir més endavant.
- **Servidor gratuït.** Els projectes gratuïts tenen límits d’ús i poden pausar-se si estan molts dies sense activitat; es reactiven des del panell.
- **Revisió legal.** Convé que algú amb coneixements de protecció de dades revisi el text de privadesa abans de llançar-lo públicament.
