module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
); 

    parameter A='d0,F='d1, X1='d2,X2='d3,X3='d4,X4='d8, P1='d5,P0='d6,TWOCLK='d7;
    reg [3:0] ps,ns;
    
    always@(posedge clk)
        if(~resetn) ps<=A;
    	else ps<=ns;
    
    always@(*)
        case(ps) 
            A: begin ns<=F; f<='d0; g<='d0;end
			F: begin ns<=X1; f<='d1; g<='d0;end
            X1:begin ns<=x?X2:X1; f<='d0; g<='d0;end
            X2:begin ns<=x?X2:X3; f<='d0; g<='d0;end
            X3:begin ns<=x?X4:X1; f<='d0; g<='d0;end
            X4:begin ns<=y?P1:TWOCLK; f<='d0; g<='d1;end
            TWOCLK:begin ns<=y?P1:P0; f<='d0; g<='d1;end
            P1:begin ns<=P1; f<='d0; g<='d1;end
            P0:begin ns<=P0; f<='d0; g<='d0;end
            default: begin ns<=A; f<='d0; g<='d0;end
        endcase
    
    
endmodule

