set ::env(DESIGN_NAME) computer
set ::env(VERILOG_FILES) "\
  $::env(DESIGN_DIR)/src/computer.v \
  $::env(DESIGN_DIR)/src/alu.v \
  $::env(DESIGN_DIR)/src/pc.v \
  $::env(DESIGN_DIR)/src/mux2.v \
  $::env(DESIGN_DIR)/src/instruction_memory_synth.v \
  $::env(DESIGN_DIR)/src/register.v \
  $::env(DESIGN_DIR)/src/data_memory.v"
set ::env(CLOCK_PORT)   clk
set ::env(CLOCK_PERIOD) 20.0
set ::env(SDC_FILE) "$::env(DESIGN_DIR)/computer.sdc"
set ::env(PNR_SDC_FILE) "$::env(SDC_FILE)"
set ::env(SIGNOFF_SDC_FILE) "$::env(SDC_FILE)"
# --- Tamaño absoluto para evitar PDN-0175 ---
set ::env(FP_SIZING) "absolute"
# micrones: (xlo ylo xhi yhi). 200x200 es holgado para un core chico.
set ::env(DIE_AREA) "0 0 200 200"

# baja la utilización/packing para evitar congestión en diseños diminutos
set ::env(FP_CORE_UTIL) 20
set ::env(PL_TARGET_DENSITY) 0.30
