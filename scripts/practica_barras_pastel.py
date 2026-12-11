from pathlib import Path
import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

SIERRA_COL, COSTA_COL = "#1e6f5c", "#c84b31"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG en figuras/ y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # 1. Carga de datos
    ventas = pd.read_csv("data/ventas_diarias.csv")

    # 2. Tablas de frecuencia absoluta y relativa
    frec_region = pd.DataFrame({
        "Dias": ventas["region"].value_counts(),
        "Frec_relativa": ventas["region"].value_counts(normalize=True)
    }).reindex(["Sierra", "Costa"])

    frec_sucursal = pd.DataFrame({
        "Dias": ventas["sucursal"].value_counts(),
        "Frec_relativa": ventas["sucursal"].value_counts(normalize=True)
    })

    assert frec_region["Dias"].sum() == 280
    assert round(frec_region["Frec_relativa"].sum(), 6) == 1.0

    # 3. Barras de días por región
    fig, ax = plt.subplots(figsize=(6.5, 4))
    frec_region["Dias"].plot(kind="bar", ax=ax, color=[SIERRA_COL, COSTA_COL], width=0.55)
    ax.set_title("Días de venta registrados por región (28/09–22/11/2026)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_dias_region")

    # 4. Barras de días por sucursal (horizontales)
    mapa_region = ventas[["sucursal", "region"]].drop_duplicates().set_index("sucursal")["region"]
    orden_suc_dias = ["Cuenca", "Guayaquil Centro", "Guayaquil Norte", "Quito Norte", "Quito Sur"]
    dias_suc = frec_sucursal.reindex(orden_suc_dias)["Dias"]
    colores_suc_dias = [SIERRA_COL if mapa_region[s] == "Sierra" else COSTA_COL for s in dias_suc.index]

    fig, ax = plt.subplots(figsize=(7, 4))
    dias_suc.plot(kind="barh", ax=ax, color=colores_suc_dias, width=0.55)
    ax.set_title("Días de venta registrados por sucursal (28/09–22/11/2026)")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel("")
    ax.set_xlim(0, 60)
    guardar(fig, "barras_dias_sucursal")

    # 5. Volumen y venta media por día
    vol_region = ventas.groupby("region")["ventas"].sum().reindex(["Sierra", "Costa"])
    resumen_region = pd.DataFrame({
        "Dias": frec_region["Dias"],
        "Pct_dias": frec_region["Frec_relativa"] * 100,
        "Ventas_USD": vol_region,
        "Pct_volumen": (vol_region / vol_region.sum()) * 100,
        "Venta_media_dia": vol_region / frec_region["Dias"]
    })

    vol_sucursal = ventas.groupby("sucursal")["ventas"].sum().sort_values(ascending=True)

    # 6. Barras de volumen por región y por sucursal
    formato_miles = FuncFormatter(lambda x, _: f"{int(x):,}")

    fig, ax = plt.subplots(figsize=(6.5, 4))
    vol_region.plot(kind="bar", ax=ax, color=[SIERRA_COL, COSTA_COL], width=0.55)
    ax.set_title("Ventas totales por región (USD, 28/09–22/11/2026)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, 300000)
    ax.yaxis.set_major_formatter(formato_miles)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_volumen_region")

    colores_suc_vol = [SIERRA_COL if mapa_region[s] == "Sierra" else COSTA_COL for s in vol_sucursal.index]
    fig, ax = plt.subplots(figsize=(7, 4))
    vol_sucursal.plot(kind="barh", ax=ax, color=colores_suc_vol, width=0.55)
    ax.set_title("Ventas totales por sucursal (USD, 28/09–22/11/2026)")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("")
    ax.set_xlim(0, 145000)
    ax.xaxis.set_major_formatter(formato_miles)
    guardar(fig, "barras_volumen_sucursal")

    # 7. Pastel de proporción de días por región
    fig, ax = plt.subplots(figsize=(5.5, 4.5))
    frec_region["Dias"].plot(
        kind="pie",
        ax=ax,
        colors=[SIERRA_COL, COSTA_COL],
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        pctdistance=0.62,
        textprops={"color": "white", "fontsize": 10}
    )
    ax.set_ylabel("")
    ax.set_title("Proporción de días por región (base: 280 días)")
    guardar(fig, "pastel_dias_region")

    # 8. Pastel de participación en ventas por sucursal
    vol_suc_desc = vol_sucursal.sort_values(ascending=False)
    tonos_pastel = ["#c84b31", "#e68a5c", "#1e6f5c", "#4b9b87", "#8ec5b6"]

    fig, ax = plt.subplots(figsize=(6, 4.5))
    vol_suc_desc.plot(
        kind="pie",
        ax=ax,
        colors=tonos_pastel,
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        pctdistance=0.65,
        textprops={"color": "black", "fontsize": 9.5}
    )
    ax.set_ylabel("")
    ax.set_title("Participación en ventas por sucursal (base: USD)")
    guardar(fig, "pastel_volumen_sucursal")

    # 9. Resumen en consola
    print("\n=== FRECUENCIA POR REGIÓN ===")
    print(frec_region)
    print("\n=== FRECUENCIA POR SUCURSAL ===")
    print(frec_sucursal)
    print("\n=== DÍAS VS. VOLUMEN ===")
    print(resumen_region.round(1))
    print("\n=== VOLUMEN POR SUCURSAL ===")
    print(vol_suc_desc)
    print(f"\nListo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
