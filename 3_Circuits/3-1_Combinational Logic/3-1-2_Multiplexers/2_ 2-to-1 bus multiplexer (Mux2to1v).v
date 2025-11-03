module top_module( 
    input [99:0] a, b,
    input sel,
    output [99:0] out );

    assign out = (sel==1'b0)?a:b;
    
endmodule

/*
module top_module (
	input [99:0] a,
	input [99:0] b,
	input sel,
	output [99:0] out
);

	assign out = sel ? b : a;
	
	// The following doesn't work. Why?
	// assign out = (sel & b) | (~sel & a);
	
endmodule
*/