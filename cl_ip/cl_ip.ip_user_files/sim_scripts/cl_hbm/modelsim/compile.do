vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/hbm_v1_0_20

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap hbm_v1_0_20 modelsim_lib/msim/hbm_v1_0_20

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L hbm_v1_0_20 "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/clk_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -mfcu  -sv -L hbm_v1_0_20 "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -64 -93  \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L hbm_v1_0_20 "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl/hbm_v1_0_20.sv" \

vlog -work hbm_v1_0_20 -64 -incr -mfcu  -sv -L hbm_v1_0_20 "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" \
"../../../ipstatic/hdl/rtl/hbm_top.sv" \
"../../../ipstatic/hdl/rtl/hbm_apb_mst.sv" \
"../../../ipstatic/hdl/rtl/hbm_temp_rd.sv" \
"../../../ipstatic/hdl/rtl/hbm_apb_arbiter.sv" \
"../../../ipstatic/hdl/rtl/hbm_data_fetch.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  -sv -L hbm_v1_0_20 "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/verif/model/hbm_model.sv" \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/sim/cl_hbm.sv" \

vlog -work xil_defaultlib \
"glbl.v"

