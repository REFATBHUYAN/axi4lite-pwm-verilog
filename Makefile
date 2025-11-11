
VVP = vvp
IVER = iverilog
VFILES = src/axi_pwm.v tb/axi_pwm_tb.v

all: sim

sim: build run

build:
	$(IVER) -g2012 -o sim.vvp $(VFILES)

run:
	$(VVP) sim.vvp

wave: sim
	# open GTKWave on produced VCD (mac): gtkwave wave.vcd &
	gtkwave wave.vcd &

clean:
	rm -f sim.vvp wave.vcd wave.fst wave.aux wave.vcd
