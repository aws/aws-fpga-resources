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
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/clk_mmcm_hbm_mmcm_pll_drp.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_conv_funs_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_proc_common_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_ipif_pkg.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_family_support.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_family.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_soft_reset.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/proc_common_v3_00_a/hdl/src/vhdl/clk_mmcm_hbm_pselect_f.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_hbm_address_decoder.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_hbm_slave_attachment.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/axi_lite_ipif_v1_01_a/hdl/src/vhdl/clk_mmcm_hbm_axi_lite_ipif.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/clk_mmcm_hbm_clk_wiz_drp.vhd" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/clk_mmcm_hbm_axi_clk_config.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic" "+incdir+$XILINX_VIVADO/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/clk_mmcm_hbm_clk_wiz.v" \
"../../../../cl_ip.gen/sources_1/ip/clk_mmcm_hbm/clk_mmcm_hbm.v" \

vlog -work xil_defaultlib \
"glbl.v"

