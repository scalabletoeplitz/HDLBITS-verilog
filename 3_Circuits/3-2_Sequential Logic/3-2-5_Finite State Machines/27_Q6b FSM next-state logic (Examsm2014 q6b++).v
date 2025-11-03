module top_module (
    input [3:1] y,
    input w,
    output Y2);
	
    parameter A=3'b000, B=3'b001, C=3'b010, D=3'b011, E=3'b100, F=3'b101;
    reg [2:0] ns;
    
    always@(*)begin
        case(y[3:1])
            A: begin ns=w?A:B; Y2<=ns[1]; end
            B: begin ns=w?D:C; Y2<=ns[1]; end
            C: begin ns=w?D:E; Y2<=ns[1]; end
            D: begin ns=w?A:F; Y2<=ns[1]; end
            E: begin ns=w?D:E; Y2<=ns[1]; end
            F: begin ns=w?D:C; Y2<=ns[1]; end
            default: ns=A;
        endcase
    end
 

    
endmodule
