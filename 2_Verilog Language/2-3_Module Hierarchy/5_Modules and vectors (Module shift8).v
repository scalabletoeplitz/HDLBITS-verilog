module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    //Connecting the output of my_dff8
    wire [7:0] x, y, z;
    
    my_dff8 ( clk, d, x );
    my_dff8 ( clk, x, y );
    my_dff8 ( clk, y, z );
    
    always@(*)
        begin
            case(sel)
                2'b00: q = d;
                2'b01: q = x;
                2'b10: q = y;
                2'b11: q = z;
            endcase
        end
    

endmodule
/*
module Multiplexer_2to1(
    input [1:0] sel,  
    input [7:0] d0,d1,d2,d3, 
    output [7:0] sel_out
);
    always@(*)
        begin
            case(sel)
                2'b00: sel_out = d0;
                2'b01: sel_out = d1;
                2'b10: sel_out = d2;
                2'b11: sel_out = d3;
            endcase
        end
endmodule*/
