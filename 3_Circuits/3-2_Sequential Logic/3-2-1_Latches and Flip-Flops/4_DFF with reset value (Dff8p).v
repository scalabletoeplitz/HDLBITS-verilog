module top_module (
    input clk,
    input reset,
    input [7:0] d,
    output [7:0] q
);
    always@(negedge clk)
        q <= (reset)?8'h34:d; // 8代表8-bit
							  // h代表16進制ㄤ; 0x36代表16進制的36; 0x代表16進制 		
endmodule
