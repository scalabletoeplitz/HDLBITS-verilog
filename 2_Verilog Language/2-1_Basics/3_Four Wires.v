module top_module( 
    input a,b,c,
    output w,x,y,z );
    
    
    wire w0, w1, w2, w3;
    
    assign w0 = a;
    assign w1 = b;
	assign w2 = b;
    assign w3 = c;
    
    assign w = w0;
    assign x = w1;
    assign y = w2;
    assign z = w3;
    
endmodule