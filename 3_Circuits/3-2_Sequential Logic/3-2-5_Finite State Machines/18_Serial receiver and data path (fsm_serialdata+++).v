module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
	parameter IDLE='d0, START='d1, DATA='d2, STOP='d3, ERROR='d4;
    reg [2:0] cs,ns;
    reg [3:0] cnt;
    reg [0:0] done_r;
    reg [7:0] out_r;
    
    always@(posedge clk)begin 
        if(reset)begin
            cs <= IDLE;
            cnt <= 'd0;
        end else begin
            cs <= ns;
            case(ns)
            	START: cnt<=0;
                DATA: cnt<=cnt+1;
                default: cnt<=cnt;
            endcase
        end
    end
    

    always@(*)begin 
        case(cs)
            IDLE: ns = (!in)?START:IDLE;
            START: ns = DATA;
            DATA: ns = (cnt==8)?(in?STOP:ERROR):DATA; // cnt doesn't eaqual to 8, and then read the data until it equals 8.
            STOP: ns = in?IDLE:START;                 
            ERROR: ns = in?IDLE:ERROR;
       		default: ns = IDLE;
        endcase
    end
    
    always@(posedge clk)begin 
        if(reset)
            out_r<=0;
        else begin
            case(ns)
           		START: out_r <= 0;
                DATA: out_r <= {in,out_r[7:1]};
            	//default: out_r <= 0;  
            endcase
        end
        
    end
    
    always@(posedge clk)begin 
        case(ns)
        	STOP: done_r <= 1;
            default: done_r <= 0;
        endcase
    end
    
    assign done = done_r;
    assign out_byte = out_r;
    
    // Use FSM from Fsm_serial

    // New: Datapath to latch input bits.

endmodule
