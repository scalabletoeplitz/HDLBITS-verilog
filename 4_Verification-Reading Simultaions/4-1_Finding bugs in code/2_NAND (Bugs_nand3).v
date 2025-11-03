module top_module (input a, input b, input c, output out);//

    wire in_3_Nand;
    andgate inst1 ( in_3_Nand, b, c, a, 'd1, 'd1 );
	assign out = ~in_3_Nand;
    
    
    
endmodule
