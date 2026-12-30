transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/xil_defaultlib
vlib riviera/hbm_v1_0_20

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib
vmap hbm_v1_0_20 riviera/hbm_v1_0_20

vlog -work xilinx_vip  -incr "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l hbm_v1_0_20 \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/axi_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/clk_vip_if.sv" \
"$XILINX_VIVADO/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l hbm_v1_0_20 \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l hbm_v1_0_20 \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl/hbm_v1_0_20.sv" \

vlog -work hbm_v1_0_20  -incr "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l hbm_v1_0_20 \
"../../../ipstatic/hdl/rtl/hbm_top.sv" \
"../../../ipstatic/hdl/rtl/hbm_apb_mst.sv" \
"../../../ipstatic/hdl/rtl/hbm_temp_rd.sv" \
"../../../ipstatic/hdl/rtl/hbm_apb_arbiter.sv" \
"../../../ipstatic/hdl/rtl/hbm_data_fetch.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../cl_ip.gen/sources_1/ip/cl_hbm/hdl/rtl" "+incdir+../../../ipstatic/verif/model" "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+$XILINX_VIVADO/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l hbm_v1_0_20 \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/verif/model/hbm_model.sv" \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm/sim/cl_hbm.sv" \

vlog -work xil_defaultlib \
"glbl.v"

