
module top_module #(parameter WIDTH=16)
    ( 
        input [WIDTH-1:0] a, b, c, d, e, f, g, h, i,
    	input [3:0] sel,
    	output [WIDTH-1:0] out 
    );

    always@(*)
        begin
            case(sel)
                4'b0000: out = a;
                4'b0001: out = b;
                4'b0010: out = c;
                4'b0011: out = d;
                4'b0100: out = e;
                4'b0101: out = f;
                4'b0110: out = g;
                4'b0111: out = h;
                4'b1000: out = i;
                default: out = 16'hffff;
              //4'b1001: out = {WIDTH{1}};
              //4'b1010: out = {WIDTH{1}};
              //4'b1011: out = {WIDTH{1}};
              //4'b1100: out = {WIDTH{1}};
              //4'b1101: out = {WIDTH{1}};
              //4'b1111: out = {WIDTH{1}};
            endcase
        end
    
endmodule

/*
module top_module #(parameter WIDTH=16)
  (input [WIDTH-1:0] a, // Input data for selection 0
   input [WIDTH-1:0] b, // Input data for selection 1
   input [WIDTH-1:0] c, // Input data for selection 2
   input [WIDTH-1:0] d, // Input data for selection 3
   input [WIDTH-1:0] e, // Input data for selection 4
   input [WIDTH-1:0] f, // Input data for selection 5
   input [WIDTH-1:0] g, // Input data for selection 6
   input [WIDTH-1:0] h, // Input data for selection 7
   input [WIDTH-1:0] i, // Input data for selection 8
   input [3:0] sel,     // Selection lines (4 bits needed for 9 selections)
   output [WIDTH-1:0] out // Output
  );

  always @(*)
  begin
    case(sel)
      4'b0000: out = a;
      4'b0001: out = b;
      4'b0010: out = c;
      4'b0011: out = d;
      4'b0100: out = e;
      4'b0101: out = f;
      4'b0110: out = g;
      4'b0111: out = h;
      4'b1000: out = i;
      default: out = {WIDTH{1}}; // Set all output bits to '1' for unused cases
    endcase
  end

endmodule
*/

/*module top_module (
	input [15:0] a,
	input [15:0] b,
	input [15:0] c,
	input [15:0] d,
	input [15:0] e,
	input [15:0] f,
	input [15:0] g,
	input [15:0] h,
	input [15:0] i,
	input [3:0] sel,
	output logic [15:0] out
);

	// Case statements can only be used inside procedural blocks (always block)
	// This is a combinational circuit, so use a combinational always @(*) block.
	always @(*) begin
		out = '1;		// '1 is a special literal syntax for a number with all bits set to 1.
						// '0, 'x, and 'z are also valid.
						// I prefer to assign a default value to 'out' instead of using a
						// default case.
		case (sel)
			4'h0: out = a;
			4'h1: out = b;
			4'h2: out = c;
			4'h3: out = d;
      
			4'h4: out = e;
			4'h5: out = f;
			4'h6: out = g;
			4'h7: out = h;
			4'h8: out = i;
		endcase
	end
	
endmodule
*/