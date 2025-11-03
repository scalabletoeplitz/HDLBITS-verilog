module top_module ( output reg A, output reg B );//

    // generate input patterns here
   /*
    initial begin      ======correcet======
		A='d0;
        B='d0;
        
        #10;
        A='d1;
        B='d0;
        
        #5;
        A='d1;
        B='d1;
        
        #5;
        A='d0;
        B='d1;
        
        #20;
        A='d0;
        B='d0;
    end*/

        initial begin //======correcet======
		A='d0;
        B='d0;
        #10 A='d1; B='d0;
        #5 A='d1;B='d1;
        #5 A='d0;B='d1;
        #20 A='d0;B='d0;
    end
    
     /*initial begin   ======correcet======
    	A=0;
    	B=0;
	#10 A=1;
	#5 B=1;
	#5 A=0;
	#20 B=0;
    end*/

endmodule
