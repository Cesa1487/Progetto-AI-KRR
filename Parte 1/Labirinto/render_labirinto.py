import re
import matplotlib.pyplot as plt
import matplotlib.patches as patches

# Mappa delle azioni Prolog -> (delta_riga, delta_colonna)
MOSSE = {
    "nord": (-1, 0),
    "sud": (1, 0),
    "est": (0, 1),
    "ovest": (0, -1),
    "nordEst": (-1, 1),
    "nordOvest": (-1, -1),
    "sudEst": (1, 1),
    "sudOvest": (1, -1),
}

def carica_labirinto(percorso_pl):
    with open(percorso_pl, "r", encoding="utf-8") as f:
        testo = f.read()

    # Rimuove eventuali commenti Prolog (%)
    testo = re.sub(r"%.*", "", testo)

    righe = int(re.search(r"num_righe\((\d+)\)", testo).group(1))
    colonne = int(re.search(r"num_col\((\d+)\)", testo).group(1))

    m_start = re.search(r"iniziale\(pos\((\d+),(\d+)\)\)", testo)
    start = (int(m_start.group(1)), int(m_start.group(2)))

    goals = [
        (int(r), int(c))
        for r, c in re.findall(r"finale\(pos\((\d+),(\d+)\)\)", testo)
    ]
    ostacoli = {
        (int(r), int(c))
        for r, c in re.findall(r"occupata\(pos\((\d+),(\d+)\)\)", testo)
    }

    return righe, colonne, start, goals, ostacoli

def calcola_percorso(start, lista_azioni):
    percorso = [start]
    r, c = start
    for az in lista_azioni:
        dr, dc = MOSSE[az]
        r, c = r + dr, c + dc
        percorso.append((r, c))
    return percorso

def disegna_labirinto(percorso_pl, azioni_prolog_str="", output_png="labirinto.png", titolo=""):
    righe, colonne, start, goals, ostacoli = carica_labirinto(percorso_pl)

    # Pulisce la stringa copiata da SWI-Prolog, es. "[est, sudEst, sud]"
    azioni = [
        a.strip()
        for a in azioni_prolog_str.strip("[] \n\t").split(",")
        if a.strip()
    ]
    percorso = calcola_percorso(start, azioni) if azioni else []

    fig, ax = plt.subplots(figsize=(max(6, colonne * 0.55), max(6, righe * 0.55)))

    # Disegna le celle della griglia (coordinate 1-based come in Prolog)
    for r in range(1, righe + 1):
        for c in range(1, colonne + 1):
            if (r, c) in ostacoli:
                colore = "#2C3E50"  # Grigio scuro per i muri
            elif (r, c) == start:
                colore = "#27AE60"  # Verde per partenza
            elif (r, c) in goals:
                colore = "#E74C3C"  # Rosso per le uscite
            else:
                colore = "#ECF0F1"  # Grigio chiaro per celle libere

            # In matplotlib y=0 è in basso, quindi invertiamo la riga per avere riga 1 in alto
            rect = patches.Rectangle(
                (c - 0.5, righe - r + 0.5), 1, 1,
                linewidth=1, edgecolor="#BDC3C7", facecolor=colore
            )
            ax.add_patch(rect)

            # Etichette testuali su Start e Goal
            if (r, c) == start:
                ax.text(c, righe - r + 1, "S", ha="center", va="center",
                        color="white", fontweight="bold", fontsize=11)
            elif (r, c) in goals:
                ax.text(c, righe - r + 1, "G", ha="center", va="center",
                        color="white", fontweight="bold", fontsize=11)

    # Disegna la traiettoria con frecce passo-passo
    if len(percorso) > 1:
        xs = [c for (_, c) in percorso]
        ys = [righe - r + 1 for (r, _) in percorso]
        ax.plot(xs, ys, color="#2980B9", linewidth=2.5, zorder=4)
        ax.scatter(xs[1:-1], ys[1:-1], color="#2980B9", s=25, zorder=5)

        # Frecce direzionali su ogni segmento
        for i in range(len(xs) - 1):
            ax.annotate(
                "", xy=(xs[i + 1], ys[i + 1]), xytext=(xs[i], ys[i]),
                arrowprops=dict(arrowstyle="->", color="#1A5276", lw=1.8),
                zorder=6
            )

    # Impostazioni assi 1..N come nella matrice Prolog
    ax.set_xlim(0.5, colonne + 0.5)
    ax.set_ylim(0.5, righe + 0.5)
    ax.set_xticks(range(1, colonne + 1))
    ax.set_yticks(range(1, righe + 1))
    ax.set_yticklabels(range(righe, 0, -1))
    ax.set_aspect("equal")
    ax.set_xlabel("Colonna")
    ax.set_ylabel("Riga")
    if titolo:
        ax.set_title(titolo, fontsize=13, fontweight="bold", pad=12)

    # Legenda fuori dal grafico
    legenda = [
        patches.Patch(color="#27AE60", label="Partenza (S)"),
        patches.Patch(color="#E74C3C", label="Uscita / Goal (G)"),
        patches.Patch(color="#2C3E50", label="Ostacolo"),
        patches.Patch(color="#2980B9", label=f"Cammino ottimo ({len(azioni)} mosse)"),
    ]
    ax.legend(handles=legenda, loc="upper center", bbox_to_anchor=(0.5, -0.08), ncol=2, frameon=False)

    plt.tight_layout()
    plt.savefig(output_png, dpi=300, bbox_inches="tight")
    plt.close()
    print(f"Salvato: {output_png}")


if __name__ == "__main__":
    # T1: Baseline & Corner-Cutting
    disegna_labirinto(
        percorso_pl="test1_baseline.pl",
        azioni_prolog_str="[sud,sud,sud,sudEst,est,est,est,sudEst]",
        output_png="slide_test1.png",
        titolo="Test 1 (6x6) - Scelta Uscita e Anti Corner-Cutting (Costo: 13)"
    )

    # T2: Uscite Irraggiungibili (nessuna freccia perché ritorna false)
    disegna_labirinto(
        percorso_pl="test2_irraggiungibile.pl",
        azioni_prolog_str="",
        output_png="slide_test2.png",
        titolo="Test 2 (5x5) - Uscite Irraggiungibili (Risultato: false)"
    )

    # T3: Inganno Euristico (Trappola a U)
    disegna_labirinto(
        percorso_pl="test3_inganno.pl",
        azioni_prolog_str="[sud,sud,sud,sud]",
        output_png="slide_test3.png",
        titolo="Test 3 (8x8) - Inganno Euristico / Trappola a U (Costo: 4)"
    )

    # T4: Serpentina Media 8x8
    disegna_labirinto(
        percorso_pl="test4_serpentina8x8.pl",
        azioni_prolog_str="[est,est,est,est,est,est,sud,sud,ovest,ovest,ovest,ovest,ovest,sudOvest,sud,sud]",
        output_png="slide_test4.png",
        titolo="Test 4 (8x8) - Serpentina Media (Costo: 28)"
    )

    # T5: Stress Test 15x15
    disegna_labirinto(
        percorso_pl="test5_serpentina15x15.pl",
        azioni_prolog_str="[est,est,est,est,est,est,est,est,est,est,sudEst,est,sud,sud,ovest,ovest,ovest,ovest,ovest,ovest,ovest,ovest,ovest,sudOvest,sud,sud,est,est,est,est,est,est,est,est,est,est,est,sudEst,sud,sud,sud,sud,sud,sud,sud]",
        output_png="slide_test5.png",
        titolo="Test 5 (15x15) - Serpentina: A* 5ms vs IDA* Timeout (Costo: 79)"
    )