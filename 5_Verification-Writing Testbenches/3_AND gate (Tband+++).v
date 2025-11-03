module top_module();
    reg [1:0] in;
    wire out;
    
    andgate t1(
        .in(in),
        .out(out)
    );
    
    initial begin
    	in='d0;
        #10 in[0]='d1;
        #10 in[0]='d0; in[1]='d1;
        #10 in[0]='d1; in[1]='d1;
    end
        
    
endmodule
