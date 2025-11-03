module top_module (
    input clk,
    input areset,
    input x,
    output z
); 

    parameter S0='d0, S1='d1;
    reg [0:0] ps,ns;
    
    always@(posedge clk or posedge areset)
        if(areset) ps<=S0;
    	else ps<=ns;
    
    always@(*)begin
        case(ps)
            S0:if(x==1) begin z<='b1; ns=S1; end 
            else begin z<='b0; ns=S0; end
            
            S1:if(x==1) begin z<='b0; ns=S1; end 
            else begin z<='b1; ns=S1; end
            
            default: begin ns=S0; z<='b0; end  
        endcase
    end
    /*
    always@(posedge clk or posedge areset)begin 
        if(areset) z<='b0;
        
        else begin
            case(ns)
                
        end
    end*/
    
endmodule
