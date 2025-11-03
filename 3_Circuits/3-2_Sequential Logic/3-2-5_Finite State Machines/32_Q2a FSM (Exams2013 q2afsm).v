module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input [3:1] r,   // request
    output [3:1] g   // grant
); 

    parameter A='d0, B='d1, C='d2, D='d3;
    reg [1:0] ps,ns;
    
    always@(posedge clk)
        if(!resetn) ps<=A;
        else ps<=ns; 
 
    
    always@(*)
        case(ps)
            A:begin
                g<=3'b000;
                if(r[1]) ns<=B; 
                else if((~r[1])&&r[2]) ns<=C; 
                else if((~r[1])&&(~r[2])&&r[3]) ns<=D;  
               	else ns<=A; 
            end
            B:begin 
                g<=3'b001;
                ns=(r[1])?B:A;
            end
            C:begin 
                g<=3'b010;
                ns=(r[2])?C:A;
            end
            D:begin 
                g<=3'b100;
                ns=(r[3])?D:A;
            end
            default: begin ns<=A; g<=3'b000; end 
        endcase 
  
    
endmodule
