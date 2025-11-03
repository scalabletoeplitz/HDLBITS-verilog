module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire carry; 
    wire [31:16] out0, out1;
    
    //perform 16-bit within [15:0]
    add16(.a(a[15:0]),
          .b(b[15:0]),
          .cin(1'b0),
          .sum(sum[15:0]),
          .cout(carry));
    //perform 16-bit within [31:16] 
    add16(.a(a[31:16]),
          .b(b[31:16]),
          .cin(1'b0),
          .sum(out0[31:16]),);
    
    add16(.a(a[31:16]),
          .b(b[31:16]),
          .cin(1'b1),
          .sum(out1[31:16]),);   
    
    //carry==1(true) sum = out1; carry == 0(false) sum = out0
    assign sum[31:16] = carry? out1:out0; 
endmodule