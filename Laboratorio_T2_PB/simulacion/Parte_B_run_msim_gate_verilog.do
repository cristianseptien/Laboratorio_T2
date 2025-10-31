transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {Parte_B.vo}

vcom -93 -work work {C:/Users/crist/Documents/academico/Tecnicas y dispositivos digitales 2/Proyectos_Quartus_2/Laboratorio_T2_PB/Parte_B_test_bench.vhd}

vsim -t 1ps -L altera_ver -L cycloneiii_ver -L gate_work -L work -voptargs="+acc"  Parte_B_test_bench

add wave *
view structure
view signals
run 40 ns
