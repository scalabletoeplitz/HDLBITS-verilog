module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output shift_ena,
    output counting,
    input done_counting,
    output done,
    input ack );

    parameter S='d0, S1='d1, S11='d2, S110='d3, 
    		  B0='d4, B1='d5, B2='d6, B3='d7,
			  Count='d8, Wait='d9;
    reg [3:0] ps,ns;
    
    
    always@(posedge clk)
        if(reset) ps<=S; 
    	else ps<=ns;
    
    always@(*)
        case(ps)
            S:begin ns<=data?S1:S; shift_ena<='d0; end
            S1:begin  ns<=data?S11:S; shift_ena<='d0; end
            S11:begin  ns<=data?S11:S110; shift_ena<='d0; end
            S110:begin  ns<=data?B0:S; shift_ena<='d0; end
            B0:begin ns<=B1; shift_ena<='d1;end
            B1:begin ns<=B2; shift_ena<='d1;end
            B2:begin ns<=B3; shift_ena<='d1;end
            B3:begin ns<=Count; shift_ena<='d1;end
            Count:begin ns<=done_counting?Wait:Count; shift_ena<='d0; end
            Wait:begin ns<=ack?S:Wait; shift_ena<='d0; end
            
        	default:ns<=S;
        endcase
    
    	assign done = (ps==Wait);
    	assign counting = (ps==Count);
    
    
endmodule
