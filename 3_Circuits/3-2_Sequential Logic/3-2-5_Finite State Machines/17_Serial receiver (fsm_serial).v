module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output done
); 

    parameter IDLE='d0 ,START='d1,
    		  DATA='d2,
    		  STOP='d3, ERROR='d4;
    reg [2:0] cs,ns;
    reg [3:0] counter;
    reg done_r;
    
    always@(posedge clk)begin 
        if(reset)
            cs <= IDLE;
        else 
            cs <= ns;
    end
    
    always@(posedge clk)begin
        if(reset)
            counter <= 0;
        else begin
            case(ns)
                START: counter<=0;
                DATA: counter<=counter+1;
            	default: counter <= counter;
            endcase    
        end
    end
        
    
    always@(*)begin
        case(cs)
             IDLE: ns = (!in)?START:IDLE;  // due to the paragrphe above, start bit -> 0 
            START: ns = DATA;              //                           , stop bit -> 1
             DATA: ns = (counter==8)?(in?STOP:ERROR):DATA;  
             STOP: ns = in?IDLE:START;     
            ERROR: ns = in?IDLE:ERROR;
            default: ns = IDLE;
        endcase
    end
    
    always@(posedge clk)begin 
        case(ns)
            STOP: done_r<=1;
            default: done_r <=0;
        endcase
    end
    
    assign done = done_r;
    
    
endmodule
