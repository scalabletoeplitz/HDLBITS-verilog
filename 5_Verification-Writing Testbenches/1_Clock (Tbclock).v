module top_module ( );
	reg clk='d0;
    
    always #5 clk=~clk;
    
    dut dUT(.clk(clk));
    
endmodule
