module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);

    wire w1, w2, w3;
    
	FA fa0(.A(x[0]), .B(y[0]), .CIN(1'b0), .SUM(sum[0]), .COUT(w1));
	FA fa1(.A(x[1]), .B(y[1]), .CIN(w1), .SUM(sum[1]), .COUT(w2));
	FA fa2(.A(x[2]), .B(y[2]), .CIN(w2), .SUM(sum[2]), .COUT(w3));
	FA fa3(.A(x[3]), .B(y[3]), .CIN(w3), .SUM(sum[3]), .COUT(sum[4]));
    
    assign sum = {sum[4], sum[3], sum[2], sum[1], sum[0]};
    //assign sum = x + y // Verilog addition automatically produces the carry-out bit.
endmodule


module FA(input A, B, CIN,
         output SUM, COUT);

    assign SUM = A ^ B ^ CIN;
    assign COUT = (A&B) | (B&CIN) | (A&CIN);
    
endmodule

/*
module top_module (
	input [3:0] x,
	input [3:0] y,
	output [4:0] sum
);

	// This circuit is a 4-bit ripple-carry adder with carry-out.
	assign sum = x+y;	// Verilog addition automatically produces the carry-out bit.

	// Verilog quirk: Even though the value of (x+y) includes the carry-out, (x+y) is still considered to be a 4-bit number (The max width of the two operands).
	// This is correct:
	// assign sum = (x+y);
	// But this is incorrect:
	// assign sum = {x+y};	// Concatenation operator: This discards the carry-out
endmodule
*/