vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xpm
vlib questa_lib/msim/generic_baseblocks_v2_1_2
vlib questa_lib/msim/axi_infrastructure_v1_1_0
vlib questa_lib/msim/axi_register_slice_v2_1_37
vlib questa_lib/msim/fifo_generator_v13_2_15
vlib questa_lib/msim/axi_data_fifo_v2_1_37
vlib questa_lib/msim/axi_crossbar_v2_1_39
vlib questa_lib/msim/xil_defaultlib

vmap xpm questa_lib/msim/xpm
vmap generic_baseblocks_v2_1_2 questa_lib/msim/generic_baseblocks_v2_1_2
vmap axi_infrastructure_v1_1_0 questa_lib/msim/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_37 questa_lib/msim/axi_register_slice_v2_1_37
vmap fifo_generator_v13_2_15 questa_lib/msim/fifo_generator_v13_2_15
vmap axi_data_fifo_v2_1_37 questa_lib/msim/axi_data_fifo_v2_1_37
vmap axi_crossbar_v2_1_39 questa_lib/msim/axi_crossbar_v2_1_39
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -64 -93  \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work generic_baseblocks_v2_1_2 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/generic_baseblocks_v2_1_rfs.v" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_37 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work fifo_generator_v13_2_15 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_15 -64 -93  \
"../../../ipstatic/hdl/fifo_generator_v13_2_vh_sim_rfs.vhd" \

vlog -work fifo_generator_v13_2_15 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/fifo_generator_v13_2_vl_sim_rfs.v" \

vlog -work axi_data_fifo_v2_1_37 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_39 -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../ipstatic/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" \
"../../../../cl_ip.gen/sources_1/ip/cl_sda_axil_xbar/sim/cl_sda_axil_xbar.v" \


vlog -work xil_defaultlib \
"glbl.v"

