module top_module ();
	reg clk, reset, t;
    wire q;
    
    tff t1(
        .clk(clk),
        .reset(reset),
        .t(t),
        .q(q)
    );
    
    always@(posedge clk)
        if(reset) t<='d0;
    	else t<='d1;
    
    initial begin 
    	reset ='d0;
        #4 reset='d1;
        #7 reset='d0;
    end
        
    initial begin 
    	clk='d0;
        forever
        #5 clk=~clk;
    end
    
endmodule
