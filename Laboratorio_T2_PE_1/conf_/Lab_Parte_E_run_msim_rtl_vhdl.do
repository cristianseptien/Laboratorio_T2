transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/crist/Documents/academico/Tecnicas y dispositivos digitales 2/Proyectos_Quartus_2/Laboratorio_T2_PE/Parte_E.vhd}

vcom -93 -work work {C:/Users/crist/Documents/academico/Tecnicas y dispositivos digitales 2/Proyectos_Quartus_2/Laboratorio_T2_PE/Parte_E_test_bench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneiii -L rtl_work -L work -voptargs="+acc"  maq_est

add wave *
view structure
view signals
run 10 ms
