library(ggplot2)
library(dplyr)
library(scales)

SIERRA_COL <- "#1e6f5c"
COSTA_COL  <- "#c84b31"
dir.create("figuras", showWarnings = FALSE)

guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}

# 1. Carga de datos
ventas <- read.csv("data/ventas_diarias.csv")

# 2. Tablas de frecuencia absoluta y relativa
frec_region <- ventas |>
  count(region) |>
  mutate(prop = n / sum(n)) |>
  arrange(desc(n))

frec_sucursal <- ventas |>
  count(sucursal, region) |>
  mutate(prop = n / sum(n))

stopifnot(sum(frec_region$n) == 280)
stopifnot(abs(sum(frec_region$prop) - 1.0) < 1e-6)

# 3. Barras de días por región
p1 <- ggplot(frec_region, aes(x = reorder(region, -n), y = n, fill = region)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = SIERRA_COL, "Costa" = COSTA_COL)) +
  scale_y_continuous(limits = c(0, 200), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Días de venta registrados por región (28/09–22/11/2026)",
    x = "Región",
    y = "Días registrados"
  ) +
  theme_classic(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p1, "barras_dias_region")

# 4. Barras de días por sucursal (horizontales)
p2 <- ggplot(frec_sucursal, aes(x = n, y = sucursal, fill = region)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = SIERRA_COL, "Costa" = COSTA_COL)) +
  scale_x_continuous(limits = c(0, 60), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Días de venta registrados por sucursal (28/09–22/11/2026)",
    x = "Días registrados",
    y = NULL
  ) +
  theme_classic(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p2, "barras_dias_sucursal")

# 5. Volumen y venta media por día
vol_region <- ventas |>
  group_by(region) |>
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    .groups = "drop"
  ) |>
  mutate(
    pct_dias = (dias / sum(dias)) * 100,
    pct_volumen = (ventas_usd / sum(ventas_usd)) * 100,
    venta_media_dia = ventas_usd / dias
  ) |>
  arrange(desc(dias))

vol_sucursal <- ventas |>
  group_by(sucursal, region) |>
  summarise(ventas_usd = sum(ventas), .groups = "drop") |>
  arrange(desc(ventas_usd))

# 6. Barras de volumen por región y por sucursal
p3 <- ggplot(vol_region, aes(x = reorder(region, -ventas_usd), y = ventas_usd, fill = region)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = SIERRA_COL, "Costa" = COSTA_COL)) +
  scale_y_continuous(limits = c(0, 300000), labels = label_comma(), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Ventas totales por región (USD, 28/09–22/11/2026)",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  theme_classic(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p3, "barras_volumen_region")

p4 <- ggplot(vol_sucursal, aes(x = ventas_usd, y = reorder(sucursal, ventas_usd), fill = region)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = SIERRA_COL, "Costa" = COSTA_COL)) +
  scale_x_continuous(limits = c(0, 145000), labels = label_comma(), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Ventas totales por sucursal (USD, 28/09–22/11/2026)",
    x = "Ventas (USD)",
    y = NULL
  ) +
  theme_classic(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p4, "barras_volumen_sucursal")

# 7. Pastel de proporción de días por región
p5 <- ggplot(frec_region, aes(x = "", y = prop, fill = region)) +
  geom_col(width = 1, show.legend = FALSE) +
  coord_polar("y", start = 0) +
  scale_fill_manual(values = c("Sierra" = SIERRA_COL, "Costa" = COSTA_COL)) +
  geom_text(aes(label = paste0(region, "\n", percent(prop, accuracy = 0.1))),
            position = position_stack(vjust = 0.5), color = "white", size = 4) +
  labs(title = "Proporción de días por región (base: 280 días)") +
  theme_void(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p5, "pastel_dias_region", width = 5.5, height = 4.5)

# 8. Pastel de participación en ventas por sucursal
vol_suc_pastel <- vol_sucursal |>
  mutate(
    prop = ventas_usd / sum(ventas_usd),
    sucursal = factor(sucursal, levels = sucursal)
  )

tonos_pastel <- c(
  "Guayaquil Centro" = "#c84b31",
  "Guayaquil Norte"  = "#e68a5c",
  "Quito Norte"      = "#1e6f5c",
  "Quito Sur"        = "#4b9b87",
  "Cuenca"           = "#8ec5b6"
)

p6 <- ggplot(vol_suc_pastel, aes(x = "", y = prop, fill = sucursal)) +
  geom_col(width = 1) +
  coord_polar("y", start = 0) +
  scale_fill_manual(values = tonos_pastel, name = "Sucursal") +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5), color = "black", size = 3.5) +
  labs(title = "Participación en ventas por sucursal (base: USD)") +
  theme_void(base_size = 11) +
  theme(plot.title = element_text(hjust = 0.5))

guardar(p6, "pastel_volumen_sucursal", width = 6.5, height = 4.5)

# 9. Resumen en consola
cat("\n=== FRECUENCIA POR REGIÓN ===\n")
print(frec_region)
cat("\n=== FRECUENCIA POR SUCURSAL ===\n")
print(frec_sucursal)
cat("\n=== DÍAS VS. VOLUMEN ===\n")
print(vol_region)
cat("\n=== VOLUMEN POR SUCURSAL ===\n")
print(vol_sucursal)
