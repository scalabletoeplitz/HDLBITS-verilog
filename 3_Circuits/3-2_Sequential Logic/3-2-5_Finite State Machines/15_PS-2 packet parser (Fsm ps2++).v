module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output done); //

    parameter DONE='d0, BYTE1='d1, BYTE2='d2, BYTE3='d3;
    reg [2:0] cs,ns;
    
    // State transition logic (combinational)
    always@(*)begin
        case(cs) 
            BYTE1: ns = in[3]?BYTE2:BYTE1;
            BYTE2: ns = BYTE2?BYTE3:BYTE2;
            BYTE3: ns = BYTE3?DONE:BYTE3;
            DONE:  ns = in[3]?BYTE2:BYTE1;
            default: ns = BYTE1;
        endcase
    end
    
    // State flip-flops (sequential)
    always@(posedge clk)begin 
        if(reset)
            cs <= BYTE1;
        else
            cs <= ns;
    end
    
    // Output logic
    assign done = (cs==DONE);
    

endmodule
