onerror {quit -f}
vlib work
vlog -work work Lab_Parte_E.vo
vlog -work work Lab_Parte_E.vt
vsim -novopt -c -t 1ps -L cycloneiii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.Parte_E_vlg_vec_tst
vcd file -direction Lab_Parte_E.msim.vcd
vcd add -internal Parte_E_vlg_vec_tst/*
vcd add -internal Parte_E_vlg_vec_tst/i1/*
add wave /*
run -all
