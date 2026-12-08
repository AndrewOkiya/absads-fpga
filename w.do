# set the working dir, where all compiled verilog goes
vlib work

# compile all verilog modules in mux.v to working dir
# could also have multiple verilog files
vlog project.v

#load simulation using mux as the top level simulation module
vsim VGAoutput

#log all signals and add some signals to waveform window
log {/*}
# add wave {/*} would add all items in top level simulation module
add wave {/*}
#add wave part2/pathcontrol/current_state


# create clock
force {clk} 0 0ns, 1 {10ns} -r 20ns
force {videoclock} 1 0ns, 0 {10ns} -r 2000000ns
force {videoset} 0

run 80ns
#Reset
# first
force {videoset} 01
force {d1} 5'd1
force {d2} 5'd4
run 20ns
force {videoset} 0
run 8000000ns


