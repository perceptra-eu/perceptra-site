# perceptra-site

## Contesto condiviso Perceptra

Questo repository fa parte di Perceptra. Il contesto comune a tutto il progetto (regole, stato di sito, app e motore, team, decisioni in vigore) vive nel repository privato `perceptra-eu/perceptra-platform`, cartella `context/`, ed è condiviso da tutte le persone del team e dalle loro AI.

- All'inizio di ogni sessione leggi `context/INDEX.md` e poi i file che riguardano il lavoro. Con Claude Code lo fa l'hook `.claude/hooks/shared-context.sh`; con altri strumenti esegui `../perceptra-platform/tools/context/session-start.sh`.
- `perceptra-platform` va clonato nella stessa cartella di questo repository, oppure indicato con la variabile d'ambiente `PERCEPTRA_PLATFORM_DIR`.
- Il contesto ha la precedenza sulla memoria personale della AI. Se trovi un contrasto, dillo alla persona e correggi il file che sbaglia.
- Quando una decisione o un fatto cambia, aggiorna il contesto in `perceptra-platform` come spiega `context/COME-FUNZIONA.md`, e aggiungi la riga in `docs/DECISIONS.md`.
- Questo repository è pubblico: non copiare qui contenuti del contesto, dati interni, nomi di clienti o segreti.
