transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../ipstatic" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l xil_defaultlib \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm_mmcm/cl_hbm_mmcm_clk_wiz.v" \
"../../../../cl_ip.gen/sources_1/ip/cl_hbm_mmcm/cl_hbm_mmcm.v" \

vlog -work xil_defaultlib \
"glbl.v"

