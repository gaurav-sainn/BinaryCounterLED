transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog  -work work +incdir+C:/quartus\ prime\ projects/BinaryCounterLED {C:/quartus prime projects/BinaryCounterLED/binary_counter_led.v}

vlog  -work work +incdir+C:/quartus\ prime\ projects/BinaryCounterLED {C:/quartus prime projects/BinaryCounterLED/binary_counter_led_tb.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  binary_counter_led

add wave *
view structure
view signals
run -all
