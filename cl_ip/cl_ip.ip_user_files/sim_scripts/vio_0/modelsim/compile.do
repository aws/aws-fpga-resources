vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+../../../../cl_ip.gen/sources_1/ip/vio_0/hdl/verilog" "+incdir+../../../../cl_ip.gen/sources_1/ip/vio_0/hdl" \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -64 -93  \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+../../../../cl_ip.gen/sources_1/ip/vio_0/hdl/verilog" "+incdir+../../../../cl_ip.gen/sources_1/ip/vio_0/hdl" \
"../../../../cl_ip.gen/sources_1/ip/vio_0/sim/vio_0.v" \


vlog -work xil_defaultlib \
"glbl.v"

