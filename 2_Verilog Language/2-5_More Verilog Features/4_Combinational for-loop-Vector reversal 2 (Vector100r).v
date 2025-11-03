module top_module( 
    input [99:0] in,
    output [99:0] out
);
    ReverseBits reversing(
        .data_in(in),
        .data_out(out)
    );
   
endmodule


module ReverseBits(
    input [99:0] data_in,
    output [99:0] data_out
);
    integer i;
    
    always@(*)begin
        for(i = 0 ; i < 100 ; i++)begin
            data_out[99-i] = data_in[i];
    	end
    end
    
endmodule
    
