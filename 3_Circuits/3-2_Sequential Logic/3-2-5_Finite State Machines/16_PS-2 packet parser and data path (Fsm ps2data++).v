module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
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
    

    // New: Datapath to store incoming bytes.
    always@(posedge clk)begin 
        case(cs) 
            BYTE1: out_bytes[23:16] = in;
            BYTE2: out_bytes[15:8] = in;
            BYTE3: out_bytes[7:0] = in;
            DONE: out_bytes[23:16] = in;
            default: out_bytes = 0;
        endcase
    end
    

endmodule
