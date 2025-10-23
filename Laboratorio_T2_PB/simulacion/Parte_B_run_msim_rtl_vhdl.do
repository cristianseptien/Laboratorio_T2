transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/crist/Documents/academico/Tecnicas y dispositivos digitales 2/Proyectos_Quartus_2/Laboratorio_T2/Laboratorio_FPGA.vhd}

vcom -93 -work work {C:/Users/crist/Documents/academico/Tecnicas y dispositivos digitales 2/Proyectos_Quartus_2/Laboratorio_T2_PB/Parte_B_test_bench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneiii -L rtl_work -L work -voptargs="+acc"  Parte_B_test_bench

add wave *
view structure
view signals
run 40 ns
