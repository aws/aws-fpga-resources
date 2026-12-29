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
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/clk_mmcm_a_mmcm_pll_drp.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_conv_funs_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_proc_common_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_ipif_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_family_support.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_family.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_soft_reset.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_a_pselect_f.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_a_address_decoder.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_a_slave_attachment.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_a_axi_lite_ipif.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/clk_mmcm_a_clk_wiz_drp.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/clk_mmcm_a_axi_clk_config.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/clk_mmcm_a_clk_wiz.v" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_a/clk_mmcm_a.v" \

vlog -work xil_defaultlib \
"glbl.v"

