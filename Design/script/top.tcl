remove_design -all
#set search_path {../../lib}
set search_path{/home/cda/eda/SYNOPSYS/Design_compiler/syn/T_2022.03_SP4/libraries/syn}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

#analyze -format verilog {../../rtl/sram.v ../../rtl/dp_fifo.v ../../rtl/sync_fifo.v ../../rtl/sync_sram.v ../../rtl/fifo_sb.v ../../rtl/apb_csr.v ../../rtl/AXI_slave.v ../../rtl/apb_master_if.v ../../rtl/addr_cal.v ../../rtl/arbiter.v ../../rtl/apb_slave_selector.v ../../rtl/axi_2_apb_top.v ../../rtl/pulse_sync.v ../../rtl/sync_2dff.v }

read_Verilog ../rtl/sram.v
read_Verilog ../rtl/dp_fifo.v
read_Verilog ../rtl/sync_fifo.v
read_Verilog ../rtl/sync_sram.v
read_Verilog ../rtl/fifo_sb.v
read_Verilog ../rtl/apb_csr.v
read_Verilog ../rtl/AXI_slave.v
read_Verilog ../rtl/apb_master_if.v
read_Verilog ../rtl/arbiter.v 
read_Verilog ../rtl/apb_slave_selector.v
read_Verilog ../rtl/pulse_sync.v
read_Verilog ../rtl/sync_2dff.v
read_Verilog ../rtl/addr_cal.v 
read_Verilog ../rtl/axi_2_apb_top.v


#elaborate axi_2_apb_top

set_dont_touch [get_designs *sync_sram*]
set_dont_touch [get_designs *dp_sram*]

link

source ../constraint/top.con

check_design

current_design  axi_2_apb_top

compile_ultra -only_map -no_autoungroup

#compile_ultra -no_autoungroup

report_timing -path full > timing_report_axi_2_apb_top.txt

#report_area > area_report_axi_2_apb_top.txt

#report_power > power_report_axi_2_apb_top.txt

write_file -f verilog -hier -output ../netlist/axi_2_apb_top_netlist.v









