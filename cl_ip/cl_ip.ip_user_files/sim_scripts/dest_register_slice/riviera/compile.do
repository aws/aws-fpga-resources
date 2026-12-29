transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_register_slice_v2_1_37
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_37 riviera/axi_register_slice_v2_1_37
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l xil_defaultlib \
"$XILINX_VIVADO/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93  -incr \
"$XILINX_VIVADO/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_37  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic/hdl" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_37 -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/dest_register_slice/sim/dest_register_slice.v" \


vlog -work xil_defaultlib \
"glbl.v"

