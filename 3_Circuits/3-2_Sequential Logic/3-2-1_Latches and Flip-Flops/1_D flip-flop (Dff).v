module top_module (
    input clk,    // Clocks are used in sequential circuits
    input d,
    output reg q );//

    // Use a clocked always block
    // Copy d to q at every positive edge of clk
    // Clocked always blocks should use non-blocking assignments
    
    always@(posedge clk)begin
        q = (clk)?d:1'b0; 		// always裡面不能用assign
        
    end

endmodule


/*
module top_module(
	input clk,
	input d,
	output reg q);
	
	// Use non-blocking assignment for edge-triggered always blocks
	always @(posedge clk)
		q <= d;

	// Undefined simulation behaviour can occur if there is more than one edge-triggered
	// always block and blocking assignment is used. Which always block is simulated first?
	
endmodule
*/