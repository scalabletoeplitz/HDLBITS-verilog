module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    input w,
    output z
);

    parameter A='d1, B='d2, C='d3, D='d4, E='d5, F='d6;
    reg [2:0] ps,ns;
    
    always@(posedge clk)
        if(reset) ps<=A;
    	else ps<=ns;
    
    always@(*)
        case(ps)
            A:begin ns=w?B:A; z<='d0;end
            B:begin ns=w?C:D; z<='d0;end
            C:begin ns=w?E:D; z<='d0;end
            D:begin ns=w?F:A; z<='d0;end
            E:begin ns=w?E:D; z<='d1;end
            F:begin ns=w?C:D; z<='d1;end
            default:begin ns=A; z='d0;end
        endcase
    
endmodule
