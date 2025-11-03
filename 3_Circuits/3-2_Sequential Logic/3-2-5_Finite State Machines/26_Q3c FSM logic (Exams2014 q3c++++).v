module top_module (
    input clk,
    input [2:0] y,
    input x,
    output Y0,
    output z
);
    
    //parameter S0='d0, S1='d1, S2='d2, S3='d3, S4='d4;
    reg [2:0] ps,ns;
    
    always@(posedge clk)
        ps<=y;
    
    always@(*)begin
        Y0<=ns[0];
        case(y)
            3'b000: begin ns<=x?3'b001:3'b000; z<='d0; end
            3'b001: begin ns<=x?3'b100:3'b001; z<='d0; end
            3'b100: begin ns<=x?3'b100:3'b011; z<='d1; end
            3'b011: begin ns<=x?3'b010:3'b001; z<='d1; end
            3'b010: begin ns<=x?3'b001:3'b010; z<='d0; end
            default: begin ns<=3'b000; z<='d0; end
        endcase
    end
endmodule
