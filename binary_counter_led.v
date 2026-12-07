module binary_counter_led (
    input wire clk,
    input wire rst,
    output reg [7:0] led
);

always @(posedge clk or negedge rst)  
begin
    if (!rst)
        led <= 8'd0;
    else
        led <= led + 8'd1;
end

endmodule