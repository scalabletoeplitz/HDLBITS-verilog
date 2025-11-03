module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );

    wire c1, c2, c3;
    
    FA fa0(.A(a[0]), .B(b[0]), .CIN(cin), .S(sum[0]), .COUT(cout[0]));
    FA fa1(.A(a[1]), .B(b[1]), .CIN(cout[0]), .S(sum[1]), .COUT(cout[1]));
    FA fa2(.A(a[2]), .B(b[2]), .CIN(cout[1]), .S(sum[2]), .COUT(cout[2]));

    assign cout = {cout[2], cout[1], cout[0]}; //分別把[2][1][0]的順序丟進cout[2:0]
    
endmodule

module FA(input A, B, CIN,
      	  output S, COUT);
    
    assign S = A ^ B ^ CIN;
    assign COUT = ( A & B ) | ( B & CIN ) | ( A & CIN );
    
endmodule
    
