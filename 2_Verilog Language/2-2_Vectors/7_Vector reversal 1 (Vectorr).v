module top_module( 
    input [7:0] in,
    output [7:0] out
);
    // ReverseBits is a module
    ReverseBits DoReversing(
        .unreverse_data(in),
        .reverse_data(out)
    );
    
    
endmodule

/*
module ReverseBits(
    input [7:0] data_in,
    output [7:0] data_out
);
    integer i;
    
    always@(*)begin
        for(i = 0 ; i < 8 ; i = i+1)begin
            data_out[7-i] = data_in[i];
    	end
    end
    
endmodule
*/

module ReverseBits(
    input [7:0] unreverse_data,
    output [7:0] reverse_data 
);
    // always @(*) defines a combinational logic block that executes whenever the inputs 
	// $bits() is a system function that returns the width of a signal.
    integer i;
    always@(*)begin
        for (i = 0 ; i < $bits(reverse_data) ; i++)begin 
            reverse_data[$bits(reverse_data)-i-1] = unreverse_data[i];
    	end   
    end

endmodule

    
