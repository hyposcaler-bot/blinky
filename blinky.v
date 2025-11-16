// blinky.v
module top (
    input  CLK,    // 12 MHz clock
    output LED0,
    output LED1,
    output LED2,
    output LED3,
    output LED4,
    output LED5,
    output LED6,
    output LED7
);

    reg [23:0] counter = 0;
    
    always @(posedge CLK) begin
        counter <= counter + 1;
    end
    
    // Different blink rates for each LED
    assign LED0 = counter[20];  // Fastest
    assign LED1 = counter[21];
    assign LED2 = counter[22];
    assign LED3 = counter[23]; // slowest
    assign LED4 = counter[23];
    assign LED5 = counter[22];
    assign LED6 = counter[21];
    assign LED7 = counter[20];
endmodule
