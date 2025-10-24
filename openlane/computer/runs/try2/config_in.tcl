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
