# set the working dir, where all compiled verilog goes
vlib work

# compile all verilog modules in mux.v to working dir
# could also have multiple verilog files
vlog project.v

#load simulation using mux as the top level simulation module
vsim part2

#log all signals and add some signals to waveform window
log {/*}
# add wave {/*} would add all items in top level simulation module
add wave {/*}
add wave part2/control/current_state
add wave part2/vga/current_state

# create clock
force {iClock} 0 0ns, 1 {10ns} -r 20ns
force {idriving} 0
force {iResetn} 1

run 40000ns
#Reset
# first
force {idriving} 1
force {inext} 0
run 100ns
force {inext} 1
run 8000000ns


