module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
	parameter S0='d0, S1='d1, S2='d2;
    reg [1:0] ps,ns;
    
    
    always@(posedge clk or posedge areset) //  Reset is released and stops when Reset is asserted.
        if(areset)	ps<=S0;
    	else ps<=ns;
    
    always@(*)begin 
        //ns = S0;
        case(ps)
            S0: ns=x?S1:S0;
            S1: ns=x?S2:S1;
            S2: ns=x?S2:S1;
        	default: ns=S0;
        endcase
    end
    
    always@(posedge clk or posedge areset)begin  //  Reset is released and stops when Reset is asserted.
        if(areset)
            z <= 1'b0;
        else begin
            case(ns)
                S0:z<=1'b0;
                S1:z<=1'b1;
                S2:z<=~x;
            	default:z<=z;
            endcase
        end
    end
    //assign z = (ps==S1);
        
    
endmodule
