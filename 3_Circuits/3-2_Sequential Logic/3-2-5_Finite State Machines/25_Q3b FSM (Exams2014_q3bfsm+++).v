module top_module (
    input clk,
    input reset,   // Synchronous reset
    input x,
    output z
);

    parameter S0='d0, S1='d1, S2='d2, S3='d3, S4='d4;
    reg [2:0] ps,ns;
    
    always@(posedge clk)
        if(reset) ps<=S0;
    	else ps<=ns;
    
    always@(*)begin 
        case(ps)
            S0: if(x==0)begin ns=S0; z<='d0; end
            	else begin ns=S1; z<='d0; end
            S1: if(x==0)begin ns=S1; z<='d0; end
            	else begin ns=S2; z<='d0; end
            S2: if(x==0)begin ns=S3; z<='d1; end
           		else begin ns=S2; z<='d1; end
            S3: if(x==0)begin ns=S1; z<='d1; end
           		else begin ns=S4; z<='d1; end
            S4: if(x==0)begin ns=S4; z<='d0; end
           		else begin ns=S1; z<='d0; end
            default: begin ns=S0; z<='d0; end
        endcase
    end
            
    
    
endmodule
