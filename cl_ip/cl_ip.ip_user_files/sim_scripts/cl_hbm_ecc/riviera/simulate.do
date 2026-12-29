transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+cl_hbm_ecc  -L xil_defaultlib -L xilinx_vip -L xpm -L hbm_v1_0_18 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.cl_hbm_ecc xil_defaultlib.glbl

do {cl_hbm_ecc.udo}

run 1000ns

endsim

quit -force
