# Versionamento e ciclo di rilascio

Questo documento definisce il sistema di versionamento di **Voidblock** e il ciclo di rilascio delle build principali, delle varianti e dei pacchetti compatibili con le diverse versioni di Minecraft Java Edition.

## Componenti della versione

Una release Voidblock viene identificata da quattro elementi:

1. **Edizione di Minecraft**: attualmente `JE`, ovvero Java Edition.
2. **Versione di Minecraft**: per esempio `26.4`.
3. **Versione Voidblock**: per esempio `7.4.0`.
4. **Tipo di build**: `BUILDING`, `PRE_RELEASE`, `RELEASE_CANDIDATE` o `RELEASE`.

Il formato completo usa la build minima di Minecraft supportata, la build Minecraft attuale e la versione Voidblock:

```text
JE-<build_minima-mc>><build_corrente-mc>-<versione_voidblock>-Voidblock:<identificatore>
```

Esempio reale:

```text
JE-26.1.2>26.4.1-7.4.0-Voidblock:7.4.0
```

L'esempio indica:

- supporto minimo a Minecraft Java Edition `26.1.2`;
- supporto attuale fino a Minecraft Java Edition `26.4`;
- versione Voidblock `7.4.0`;
- identificatore della release `7.4.0`.

## Tipi di build

### Release

La Release è la build definitiva pubblicata al pubblico. È stata testata, documentata e associata a un tag GitHub.

Nel repository, una Release usa `Release Building` e `Release Versions` nel file `building_version.json`.

### Nightly

La Nightly è una build di sviluppo interna o pubblica per i test. Le Nightly possono cambiare frequentemente e non devono essere considerate definitive.

Nel repository, una Nightly usa il formato:

```text
JE-<build_minima>><build_corrente>-<versione_voidblock>-Voidblock:NIGHTLY_BUILDING_<data>.<identificatore>_[<branch>]
```

Esempio:

```text
JE-26.1.2>26.4-7.4.0-Voidblock:NIGHTLY_BUILDING_28.12.2026.51353a_[main]
```

Il campo contiene:

- la data di generazione;
- un identificatore univoco della build;
- il branch da cui è stata prodotta.

### Stati della release

Gli stati di rilascio descrivono la maturità di una build:

| Stato | Significato |
| --- | --- |
| `BUILDING` | Build in costruzione o snapshot di sviluppo |
| `PRE_RELEASE` | Build disponibile per test preliminare |
| `RELEASE_CANDIDATE` | Build candidata alla pubblicazione finale |
| `RELEASE` | Build pubblicata e ufficialmente supportata |

## Semantica della versione

La versione Voidblock segue il formato `X.Y.Z`, dove ogni posizione ha una responsabilità precisa.

```text
X.Y.Z
│ │ └── Versione di Manutenzione
│ └──── Versione Minore
└────── Versione Maggiore
```

### Versione Maggiore

La **Versione Maggiore** introduce modifiche importanti al progetto.

Può includere:

- una nuova struttura fondamentale della mappa;
- modifiche importanti alle meccaniche;
- nuove feature che cambiano l'esperienza;
- sostituzioni o rimozioni di feature esistenti;
- modifiche incompatibili con il comportamento delle versioni precedenti;
- l'aggiunta di una nuova grande versione di Minecraft supportata e di tutte le nuove features;
- il passaggio di vecchie linee in LTS o alla fine del supporto.

Un cambio di **Versione Maggiore** richiede test più estesi e deve essere documentato nel changelog.

### Versione Minore

La **Versione Minore** introduce aggiornamenti allineati alla nuova versione o al nuovo drop di Minecraft.

Può includere:

- nuove isole, strutture o contenuti minori del drop;
- miglioramenti alle feature esistenti o piccole aggiunte;
- allineamenti alle nuove modifiche di Minecraft, i drop piccoli o medi;
- correzioni e miglioramenti del codice;
- aggiunte di versioni LTS compatibili con più versioni di Minecraft;
- backporting delle modifiche verso gli overlay supportati dalle linee LTS.

Un cambio di **Versione Minore** non deve rimuovere arbitrariamente contenuti già presenti nella versione precedente.

### Versione di Manutenzione

La **Versione di Manutenzione** corregge problemi senza introdurre nuove funzionalità importanti.

Può includere:

- correzioni di bug;
- correzioni rapide per crash o perdita di dati;
- piccoli miglioramenti;
- pulizia del codice;
- aggiornamenti limitati alle traduzioni;
- aggiornamenti mirati alle versioni LTS.

Esempi:

| Numero | Tipo | Caso |
| --- | --- | --- |
| `8.0.0` | Versione Maggiore | Nuova generazione o ristrutturazione importante |
| `7.5.0` | Versione Minore | Nuovo contenuto o allineamento a un nuovo drop |
| `7.4.1` | Versione di Manutenzione | Correzione rapida su una release esistente |

## Supporto LTS

**LTS** significa _Long-Term Support_, ovvero supporto a lungo termine. Una linea LTS continua a ricevere versioni di manutenzione anche quando lo sviluppo principale è passato a una nuova versione di Minecraft o a una nuova **Versione Maggiore** o **Versione Minore** di Voidblock.

Una linea LTS può coprire una o più versioni di Minecraft compatibili. Il supporto riguarda sia le correzioni sia le funzioni necessarie alla conversione dei mondi e dei dati esistenti.

Voidblock distingue tre stati di supporto:

| Stato | Significato |
| --- | --- |
| **Supporto attivo** | La linea riceve nuove funzionalità, miglioramenti e correzioni |
| **LTS** | La linea riceve principalmente correzioni, pulizia del codice e versioni di manutenzione |
| **Obsoleta** | La linea non riceve più aggiornamenti e i relativi protocolli vengono rimossi nelle release successive |

Una linea obsoleta non viene aggiornata automaticamente. L'utente viene invitato ad aggiornare il mondo a una release ancora supportata.

### Durata

La durata di una LTS viene decisa per ogni ciclo di release e dipende da diversi fattori:

- disponibilità e durata del supporto ufficiale della versione di Minecraft;
- numero di versioni compatibili da mantenere;
- disponibilità dello sviluppatore;
- impatto tecnico delle correzioni;
- necessità di effettuare conversioni PVN, PID e SUBPID;
- tempo necessario per migrare gli utenti alla release successiva.

La durata può essere indicata in mesi o anni. Deve essere registrata nel changelog e comunicata agli utenti prima della fine del supporto.

La durata prevista può cambiare. Le date comunicate durante una release sono quindi una stima e devono essere aggiornate se il ciclo LTS viene esteso o anticipato.

### Avvisi agli utenti

Le funzioni di gioco distinguono due tipi di avviso:

1. **Avviso LTS**: viene attivato quando una linea LTS è vicina alla fine del supporto.
2. **Avviso obsoleta**: viene attivato dopo che la linea ha perso il supporto.

Nel codice, `PID_lts_warning` controlla l'avviso precedente alla fine della LTS. `PID_warning` controlla l'avviso per una versione già obsoleta.

L'avviso LTS viene normalmente preparato sulla penultima versione LTS. Quando la versione successiva diventa obsoleta, l'avviso LTS viene disattivato e viene attivato `PID_warning`.

Entrambi gli avvisi devono contenere:

- la linea o la versione interessata;
- il periodo minimo stimato per la fine del supporto;
- la release supportata consigliata;
- il collegamento alla sezione dei download o delle release.

### Quando entra in LTS

Una linea entra in LTS quando:

- lo sviluppo principale passa a una nuova versione Minecraft o a una nuova linea Voidblock;
- la linea precedente deve continuare a ricevere correzioni;
- vengono definiti quali bug e problemi possono essere corretti;
- viene scelta una data o un periodo indicativo di fine supporto;
- vengono preparate le conversioni verso la release successiva;
- viene verificata la compatibilità con i mondi già creati.

Una linea LTS mantiene il supporto delle versioni compatibili già pubblicate. Non tutti i contenuti delle nuove release devono essere aggiunti automaticamente alla LTS: l'aggiunta è possibile solo se può essere eseguita tramite backporting senza rompere il codice, i dati o le meccaniche esistenti.

### Backporting nelle linee LTS

Il backporting è il processo con cui una modifica sviluppata per la versione o l'overlay più recente viene adattata e applicata alle versioni di Minecraft precedenti ancora supportate da una linea LTS.

Voidblock può avere più overlay per release Minecraft diverse. La modifica viene normalmente sviluppata prima sull'overlay più recente, poi riportata all'indietro:

```text
Nuova modifica o correzione
        │
        ▼
Overlay della versione Minecraft più recente
        │
        ├──► Overlay LTS precedente compatibile
        ├──► Altro overlay LTS compatibile
        └──► Overlay LTS più vecchio ancora supportato
```

Il backporting può riguardare:

- bug fix e correzioni di stabilità;
- modifiche alle funzioni del datapack;
- modifiche alle scoreboard e ai protocolli PID, SUBPID o PVN;
- aggiornamenti alle funzioni di conversione;
- correzioni alle strutture;
- miglioramenti delle meccaniche e dell'ecosistema;
- traduzioni e messaggi di aggiornamento;
- contenuti minori compatibili con l'API della vecchia versione.

Non viene eseguito automaticamente. Prima di effettuare il backporting devono essere verificati:

- la compatibilità con la versione Minecraft dell'overlay;
- la disponibilità dei comandi, dei componenti e delle entità utilizzati;
- il formato dei dati e delle scoreboard;
- le differenze nelle strutture e nelle funzioni;
- la conversione richiesta per i mondi già creati;
- il livello di rischio per la correzione del bug;
- la possibilità di mantenere il comportamento originale.

Una modifica viene considerata idonea al backporting quando può essere adattata senza introdurre comportamenti imprevedibili o richiedere una nuova ristrutturazione incompatibile. Il risultato deve essere una correzione equivalente, non necessariamente identica all'implementazione della versione più recente.

### Quando termina la fase LTS

Quando una LTS termina:

1. viene pubblicata l'ultima versione di Manutenzione;
2. viene registrata la data effettiva di fine supporto;
3. viene attivato l'avviso LTS sulla penultima linea, se non è già attivo;
4. vengono chiusi i bug che non possono essere trasferiti;
5. i problemi ancora applicabili vengono spostati sulla linea supportata successiva;
6. viene attivato l'avviso della versione obsoleta;
7. viene consigliata una release attualmente supportata;
8. il changelog viene aggiornato con fine supporto e istruzioni di aggiornamento;
9. nelle release successive vengono rimossi PVN, PID e SUBPID non più necessari;
10. vengono rimossi gli avvisi e il codice obsoleto solo dopo aver completato la conversione richiesta.

## File di configurazione

Le informazioni della release sono registrate in:

```text
datapacks/Voidblock Portable/voidblock_mc*/data/voidblock/function/versions/changelog/building_version.json
```

Il file contiene almeno:

- `Release Versions`;
- `Release Building`;
- `Nightly Building`;
- `Translations_Version`;
- `Custom Structures World`;
- `Protocol Version`;
- `Protocol Identifier Data`;
- `Sub Protocol Identifier Data`;
- `Github_Tag`.

Ogni cartella `voidblock_mc<versione>` deve mantenere i propri identificatori PVN, PID e SUBPID coerenti con la versione di Minecraft supportata.

## PVN

PVN identifica il protocollo della versione:

```text
PVN_<numero_minore>_mc<versione_minecraft_senza_punti>
```

Esempio:

```text
PVN_0_mc264
```

Per le release stabili si usa preferibilmente un numero intero. Per le versioni di sviluppo può essere usata una lettera.

## PID e SUBPID

PID identifica la versione installata nel mondo:

```text
PID_<numero>_mc<versione_minecraft_senza_punti>
```

SUBPID identifica il sottoprotocollo interno della release:

```text
SUBPID_<numero>_mc<versione_minecraft_senza_punti>
```

Esempio:

```text
PID_0_mc264
SUBPID_0_mc264
```

I valori PID devono essere aggiornati anche nelle funzioni di conversione, negli avvisi e nei loop di reset.

## Rami Git e serie di versioni

I rami Git di Voidblock organizzano lo sviluppo per serie principali e correzioni temporanee. Le linee LTS fanno parte della stessa serie del ramo principale e non hanno un ramo Git separato.

### Serie principali

Una **Versione Maggiore** stabile usa come ramo la serie corrispondente Voidblock:

```text
7.X.X
8.X.X
9.X.X
```

Ogni serie può contenere più **Versioni Minori**:

```text
8.X.X
├── 8.1.X   ← linea LTS precedente
├── 8.2.0   ← versione stabile più recente
└── 8.3.0   ← futura linea, se prevista
```

Le serie principali hanno queste caratteristiche:

- ogni versione `8.X.X` appartiene alla serie Maggiore `8`;
- ogni nuova serie viene creata al passaggio alla successiva **Versione Maggiore**;
- il ramo `8.X.X` contiene tutte le versioni Minori della linea Voidblock `8`;
- una sola serie può distribuire internamente contemporaneamente il latest e LTS, durante la distribuzione e la compilazione del file zip ricordarsi di rimuovere gli overlay LTS per ridure il peso del datapack;
- una **Versione Minore** può diventare LTS senza cambiare ramo ed è dentro la stessa cartella latest.

Il ramo `main` rappresenta lo sviluppo attualmente principale. Quando viene avviata una nuova serie Maggiore, il ramo corrispondente resta separato da `main` e dalle serie precedenti e contiene tutte le sue versioni Minori, sia LTS sia stabili.

### Versioni Minori nello stesso ramo

La **Versione Minore** viene indicata in modo completo nel numero della release, ma il suo ramo Git resta quello della serie Maggiore.

```text
Ramo Git: 8.X.X
LTS:       8.1.X
Latest:    8.2.0
Futura:    8.3.0
```

In questo esempio:

- `8.2.0` è la release stabile attualmente più recente;
- `8.1.X` è una release Minore precedente entrata in LTS e continua a ricevere versioni di manutenzione;
- entrambe fanno parte del ramo `8.X.X` e dello stesso repository, anche se i relativi overlay sono configurati per versioni differenti;
- non vengono creati rami separati chiamati `8.1.X` o `8.2.X`: l'avanzamento viene registrato nei numeri di release, per esempio `8.2.0` per la linea stabile e `8.1.2` per la linea LTS;

### Sviluppo all'interno della serie

In una serie come `8.X.X` possono convivere:

- il codice della release attiva;
- il codice di una o più release LTS, solo internamente. durante la distribuzione viene separata tra la versione ultima e quella LTS;
- gli overlay Minecraft associati a ogni versione;
- le funzioni PVN, PID e SUBPID necessarie;
- i protocolli di conversione;
- gli avvisi LTS e obsoleta, solo nelle versioni LTS.

Questa organizzazione evita la gestione di un ramo Git separato per ogni **Versione Minore** e permette di mantenere tutte le versioni della stessa serie Maggiore da un'unica base e risparmiare tempo, la filosofia rimane sempre la stessa. quando si pubblica una versione di manutenzione per una linea LTS interna a `8.X.X`, la modifica viene applicata agli overlay ancora supportati e viene incrementata solo la parte finale della versione, la versione viene separata e trattata come versione apparte:

LTS:
```text
8.1.0 → 8.1.1 → 8.1.2 → 8.1.10 ecc.
```

La linea attiva continua a avanzare separatamente:

Stabile, ultima:
```text
8.2.0 → 8.2.1 (Fix rapido) → 8.3.0 → 8.4.0 ecc.
```

### Relazione tra linea attiva e linee LTS

Il workflow di sviluppo segue questa direzione:

```text
Main o 8.2.X nei rami Git (questo è un esempio, puo essere anche un'altra versione)
    ▲
    │
    ▼
Nuove modifiche o funzionalità per la 8.2.X
    ▲       │
    │       ▼
    │   Verifica del backporting, anche nello stesso commit
    │       │
    │       ├──► Backporting nella 8.1.X LTS (questo è un esempio)
    │       │
    │       │
    └───────┘
    │
    ▼
Aggiunta di una nuova versione di Minecraft, ultimo Drop dentro la codebase, quindi dentro il datapack
    │
    ▼
Nuova release stabile/Nuova versione LTS (dipende se deve essere rilasciata la LTS) che viene distribuita. Si separano le versioni di Minecraft alla fine, per allegerire lo zip.
```

Una modifica viene prima sviluppata sulla linea attiva. Se il backporting è approvato, viene adattata e applicata agli overlay LTS della stessa serie o delle serie precedenti. Il numero della **Versione di Manutenzione** viene incrementato separatamente per ogni linea Minore.

Esempio:

```text
Ramo della serie: 8.X.X
Linea attiva:     8.2.0
Linea LTS:        8.1.X
Correzione LTS:   8.1.4
```

In questo esempio `8.1.4` è una versione di manutenzione della linea LTS `8.1.X`. Tutti i cambiamenti continuano a essere gestiti nel ramo `8.X.X`.

### Rami speciali

Oltre alle serie principali, Voidblock usa rami temporanei o dedicati:

| Ramo | Uso |
| --- | --- |
| `main` | Sviluppo della release attualmente principale |
| `latest` | Backup o riferimento alla build stabile più recente |
| `docs` | Documentazione e contenuti testuali |
| `7.X.X` | Serie principale della linea Voidblock `7` |
| `8.X.X` | Serie principale della linea Voidblock `8` |
| `april_fool` | Variante speciale annuale April Fool che viene sempre fatta |
| `bedrock_edition` | Sviluppo separato della variante Bedrock in corso... |
| `1.21.X`, `1.20.X` | Linee storiche o precedenti legacy |

### Nuova serie Maggiore

Una nuova serie Maggiore segue questo processo:

1. creare il ramo `N.X.X`, dove `N` è il nuovo numero **Maggiore**;
2. selezionare la nuova linea Minecraft supportata;
3. preparare nuovi overlay, funzioni e strutture;
4. creare una **Versione Minore** iniziale;
5. testare conversioni e mondi esistenti;
6. pubblicare la prima release stabile;
7. mantenere le serie precedenti come LTS o renderle obsolete;
8. dichiarare quali overlay della serie attiva diventano LTS e quali devono essere dichiarati obsoleti.

## Tag GitHub

I tag GitHub seguono il formato:

```text
<minecraft>-JE-<numero><suffisso>
```

Esempi:

```text
26.4_JE-0
26.4_JE-0a
26.3_JE-0
26.1_JE-0_fools
```

- `0` identifica una base o una prima release;
- i suffissi `a`, `b`, `c` indicano revisioni successive;
- un numero più alto indica una fase più avanzata;
- `_fools` identifica una variante speciale;
- il tag deve corrispondere a `Github_Tag` nel file `building_version.json`.

## Generazione delle build

Il workflow GitHub `Create Builds` controlla le modifiche a `building_version.json`.

- una modifica a `Release Building` genera `Voidblock_Latest`;
- una modifica a `Nightly Building` genera `Voidblock_Nightly_Snapshots`;
- gli artifact vengono conservati per 60 giorni.

## Ciclo di rilascio e checklist

1. creare o selezionare il branch dedicato;
2. aggiornare `building_version.json`;
3. aggiornare il PVN;
4. aggiungere il PID e SUBPID alla nuova versione di Minecraft;
5. aggiungere il panorama se c'è una nuova versione di Minecraft;
6. testare l'aggiornamento in un mondo esistente;
7. testare il multiplayer;
8. aggiornare traduzioni e contenuti promozionali;
9.  creare il tag GitHub;
10. pubblicare il changelog;
11. durante la distribuzione e la compilazione del file zip ricordarsi di rimuovere gli overlay LTS, e viceversa per le ultime versioni, per ridure il peso del datapack e rimuovere la cartella assets nel resource pack
12. distribuire la Release sui canali previsti, come Discord.