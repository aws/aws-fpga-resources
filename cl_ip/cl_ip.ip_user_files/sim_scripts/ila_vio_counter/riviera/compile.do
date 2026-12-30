transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+../../../../cl_ip.gen/sources_1/ip/ila_vio_counter/hdl/verilog" -l xpm -l xil_defaultlib \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+$XILINX_VIVADO/data/rsb/busdef" "+incdir+../../../../cl_ip.gen/sources_1/ip/ila_vio_counter/hdl/verilog" -l xpm -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/ila_vio_counter/sim/ila_vio_counter.v" \


vlog -work xil_defaultlib \
"glbl.v"

