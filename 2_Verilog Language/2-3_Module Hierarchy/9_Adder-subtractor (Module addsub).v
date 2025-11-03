module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
	wire cout_l;
    wire [31:0] w_sub;
    assign w_sub = b ^ {32{sub}};
    
    add16 ( a[15:0], w_sub[15:0], sub, sum[15:0], cout_l );
    add16 ( a[31:16], w_sub[31:16], cout_l, sum[31:16],);
    
endmodule
