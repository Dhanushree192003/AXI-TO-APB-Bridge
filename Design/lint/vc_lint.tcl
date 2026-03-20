#Liberty files are needed for logical and physical netlist designs
set search_path "./"
set link_library " "

set_app_var enable_lint true

configure_lint_setup -goal lint_rtl

//analyze -verbose -format verilog "../../rtl/*"
analyze -verbose -format verilog "../../rtl/*.v"

analyze -verbose -format verilog  "../rtl/axi_2_apb_top.v  ../rtl/pulse_sync.v ../rtl/AXI_slave.v  ../rtl/sram.v ../rtl/dp_fifo.v ../rtl/fifo_sb.v ../../rtl/sync_2dff.v  ../rtl/addr_cal.v ../rtl/sync_fifo.v ../rtl/sync_sram.v ../rtl/arbiter.v ../rtl/apb_csr.v ../rtl/apb_master_if.v ../rtl/apb_slave_selector.v"     
    
elaborate axi_2_apb_top

check_lint

waive_lint -tag "STARC05-1.3.1.3" -add axi_2_apb_top

report_lint -verbose -file axi_2_apb_top.txt






