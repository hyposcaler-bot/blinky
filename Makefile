# Makefile for Alhambra II
PROJ = blinky
PIN_DEF = alhambra.pcf
DEVICE = hx8k
PACKAGE = tq144:4k
BUILD_DIR = build

all: $(BUILD_DIR)/$(PROJ).bin

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/$(PROJ).json: $(PROJ).v | $(BUILD_DIR)
	yosys -p 'synth_ice40 -top top -json $@' $<

$(BUILD_DIR)/$(PROJ).asc: $(BUILD_DIR)/$(PROJ).json $(PIN_DEF)
	nextpnr-ice40 --$(DEVICE) --package $(PACKAGE) --json $< --pcf $(PIN_DEF) --asc $@

$(BUILD_DIR)/$(PROJ).bin: $(BUILD_DIR)/$(PROJ).asc
	icepack $< $@

prog: $(BUILD_DIR)/$(PROJ).bin
	iceprog $<

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all prog clean