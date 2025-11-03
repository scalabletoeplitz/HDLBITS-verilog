module top_module (
	input [2:0] SW,      // R
	input [1:0] KEY,     // L and clk
	output [2:0] LEDR);  // Q
    
    muxdff d0(.clk(KEY[0]),.load(KEY[1]),.rin(SW[0]),.qin(LEDR[2]),.Q(LEDR[0]));
    muxdff d1(.clk(KEY[0]),.load(KEY[1]),.rin(SW[1]),.qin(LEDR[0]),.Q(LEDR[1]));
    muxdff d2(.clk(KEY[0]),.load(KEY[1]),.rin(SW[2]),.qin(LEDR[2]^LEDR[1]),.Q(LEDR[2]));
    /*
    muxdff d0(KEY[0],KEY[1],SW[0]),LEDR[2]),LEDR[0]);
    muxdff d1(KEY[0],KEY[1],SW[1]),LEDR[0]),LEDR[1]);
    muxdff d2(KEY[0],KEY[1],SW[2]),LEDR[2]^LEDR[1],LEDR[2]);
    */
endmodule

module muxdff(
	input clk,
    input load,
    input rin,
    input qin,
    output reg Q);
    always@(posedge clk)begin
    	Q <= load?rin:qin;
    end
    
endmodule
