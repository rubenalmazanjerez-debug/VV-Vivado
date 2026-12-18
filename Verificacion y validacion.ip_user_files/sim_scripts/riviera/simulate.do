transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+TB_REG_4_PIPO  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.TB_REG_4_PIPO xil_defaultlib.glbl

do {TB_REG_4_PIPO.udo}

run 1000ns

endsim

quit -force
