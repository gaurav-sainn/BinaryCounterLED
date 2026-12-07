`timescale 1ns/1ps

module binary_counter_led_tb;

reg clk;
reg rst;

wire [7:0] led;

binary_counter_led DUT (
    .clk(clk),
    .rst(rst),
    .led(led)
);

always #10 clk = ~clk;  

initial
begin
    clk = 0;
    rst = 1;

    #50;

    rst = 0;

    #500;

    $stop;
end

endmodule