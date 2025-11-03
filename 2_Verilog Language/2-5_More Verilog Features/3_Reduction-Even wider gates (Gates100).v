module top_module( 
    input [99:0] in,
    output out_and,
    output out_or,
    output out_xor 
);
    
    assign out_and = & in[99:0]; // AND: a[99] & a[98] &...& a[1] & a[0]. 
    assign out_or = | in[99:0];  //  OR: a[99] | a[98] |...| a[1] | a[0].
    assign out_xor = ^ in[99:0]; // XOR: a[99] ^ a[98] ^...^ a[1] ^ a[0].
    

endmodule
