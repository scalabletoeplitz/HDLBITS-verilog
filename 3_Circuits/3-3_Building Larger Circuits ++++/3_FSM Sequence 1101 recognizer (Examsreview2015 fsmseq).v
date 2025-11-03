module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output start_shifting);
    
    localparam S0='d0, S1='d1,S2='d2,S3='d3,S4='d4;
    reg[2:0] ps,ns;
    
    always@(posedge clk)
        if(reset) ps<=S0;
    	else ps<=ns;
    
    always@(*)
        case(ps)
            S0:begin ns<=data?S1:S0; start_shifting<='d0; end
            S1:begin ns<=data?S2:S0; start_shifting<='d0; end
            S2:begin ns<=data?S2:S3; start_shifting<='d0; end
            S3:begin ns<=data?S4:S0; start_shifting<='d0; end
            S4:begin ns<=S4; start_shifting<='d1; end
        endcase

endmodule
