transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog  -work work +incdir+. {binary_counter_led.vo}

vlog  -work work +incdir+C:/quartus\ prime\ projects/BinaryCounterLED {C:/quartus prime projects/BinaryCounterLED/binary_counter_led_tb.v}

vsim -t 1ps -L altera_ver -L altera_lnsim_ver -L cyclonev_ver -L lpm_ver -L sgate_ver -L cyclonev_hssi_ver -L altera_mf_ver -L cyclonev_pcie_hip_ver -L gate_work -L work -voptargs="+acc"  binary_counter_led

add wave *
view structure
view signals
run -all
