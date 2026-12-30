transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/generic_baseblocks_v2_1_2
vlib riviera/fifo_generator_v13_2_15
vlib riviera/axi_data_fifo_v2_1_37
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_register_slice_v2_1_37
vlib riviera/axi_protocol_converter_v2_1_38
vlib riviera/axi_clock_converter_v2_1_36
vlib riviera/blk_mem_gen_v8_4_13
vlib riviera/axi_dwidth_converter_v2_1_38
vlib riviera/xil_defaultlib

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap generic_baseblocks_v2_1_2 riviera/generic_baseblocks_v2_1_2
vmap fifo_generator_v13_2_15 riviera/fifo_generator_v13_2_15
vmap axi_data_fifo_v2_1_37 riviera/axi_data_fifo_v2_1_37
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_37 riviera/axi_register_slice_v2_1_37
vmap axi_protocol_converter_v2_1_38 riviera/axi_protocol_converter_v2_1_38
vmap axi_clock_converter_v2_1_36 riviera/axi_clock_converter_v2_1_36
vmap blk_mem_gen_v8_4_13 riviera/blk_mem_gen_v8_4_13
vmap axi_dwidth_converter_v2_1_38 riviera/axi_dwidth_converter_v2_1_38
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xilinx_vip  -incr -l hbm_v1_0_20 "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/clk_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -l hbm_v1_0_20 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work generic_baseblocks_v2_1_2  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/generic_baseblocks_v2_1_rfs.v" \

vlog -work fifo_generator_v13_2_15  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_15 -93  -incr \
"../../../ipstatic/hdl/fifo_generator_v13_2_vh_sim_rfs.vhd" \

vlog -work fifo_generator_v13_2_15  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/fifo_generator_v13_2_vl_sim_rfs.v" \

vlog -work axi_data_fifo_v2_1_37  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_37  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work axi_protocol_converter_v2_1_38  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work axi_clock_converter_v2_1_36  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_13  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_38  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l generic_baseblocks_v2_1_2 -l fifo_generator_v13_2_15 -l axi_data_fifo_v2_1_37 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l axi_protocol_converter_v2_1_38 -l axi_clock_converter_v2_1_36 -l blk_mem_gen_v8_4_13 -l axi_dwidth_converter_v2_1_38 -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/cl_axi_width_cnv_512_to_256/sim/cl_axi_width_cnv_512_to_256.v" \

vlog -work xil_defaultlib \
"glbl.v"

