module top_module();
	reg clk;
    reg in;
    reg [2:0]s;
    wire out;
    
    q7 t1(
    	.clk,
        .in,
        .s,
        .out
    );
    
    initial begin
        clk='d0;
    end
    
    always begin 
    	#5 clk=~clk;
    end
    
    initial begin
    	in='d0;
        #20 in='d1;
        #10 in='d0;
        #10 in='d1;
        #30 in='d0;
    end
        
    initial begin 
    	s='d2;
        #10 s='d6;
        #10 s='d2;
        #10 s='d7;
        #10 s='d0;
    end
    
endmodule
