# Entrega Parcial – OpenLane (sky130A)

**Estado del flujo:** SUCCESS (tag: try3)

## Entorno
- OpenLane v1.1.1
- PDK: sky130A (stdcells: `sky130_fd_sc_hd`)
- Host: Ubuntu + Docker (PDK_ROOT dentro del proyecto)

## Diseño
- Top: `computer`
- Reloj: `clk`, 20 ns (50 MHz)
- Nota: Para síntesis del ASIC se usó una ROM sintetizable sin `$readmemb` (`instruction_memory_synth.v`) sólo para evitar dependencia de `im.dat`. La simulación funcional sigue con la ROM original.

## Ajustes de flujo
- `DIE_AREA = 200 µm x 200 µm` (`FP_SIZING = absolute`)
- `PL_TARGET_DENSITY = 0.30`
- `SDC_FILE = computer.sdc` (clock explícito)

## Resultados
- **DIEAREA:** 0.04 mm² (200 µm × 200 µm)
- **Celdas de síntesis:** 8
- **Timing (Typical):** WNS = 0.00 ns, TNS = 0.00 ns
- **DRC/LVS:** 0 violaciones (Magic y KLayout)
- **Artefactos:**  
  - GDS: `openlane/computer/runs/try3/results/final/gds/computer.gds`  
  - Métricas (CSV): `openlane/computer/runs/try3/reports/metrics.csv`  
  - Manufacturability: `openlane/computer/runs/try3/reports/manufacturability.rpt`
