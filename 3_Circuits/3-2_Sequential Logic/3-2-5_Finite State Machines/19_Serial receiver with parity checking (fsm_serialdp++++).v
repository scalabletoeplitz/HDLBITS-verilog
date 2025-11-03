module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
	
    parameter IDLE='d0, DATA='d1, PARITY='d2, STOP='d3, ERROR='d4;
    reg [2:0] cs, ns;
    reg [3:0] cnt;
    reg [7:0] out;
    reg check;
    wire odd, start;
    
    parity parity2inst(
        .clk(clk),
        .reset(reset | start),
        .in(in),
        .odd(odd)
    );
    
    always@(*)begin 
    	start = 'd0;
        case(cs)
            IDLE: begin ns = in?IDLE:DATA; start='d1; end
            DATA: ns = (cnt=='d8)?PARITY:DATA;
            PARITY: ns = in?STOP:ERROR;
            STOP: begin ns = in?IDLE:DATA; start='d1; end
            ERROR: ns = in?IDLE:ERROR;
        	default: ns = IDLE;
        endcase
    end
    
    
    
    
    
    // keep FSM working  
    always@(posedge clk)begin 
        if(reset)
            cs <= IDLE;
        else
            cs <= ns;
    end
    
    // counting for receiving data 
    always@(posedge clk)begin 
        if(reset)
            cnt <= 'd0;
        else 
            case(cs)
                DATA:cnt<= cnt+'d1;
                default: cnt <= 'd0;
            endcase
    end
    
    // 
    always@(posedge clk)begin 
        if(reset)
            out<=0;
        else
            case(ns)
                DATA: out <= {in,out[7:1]};
                default: out<=out;
            endcase
    end
    
    // checking odd value
    always@(posedge clk)begin 
        if(reset)
            check<='d0;
        else
            check<=odd;
    end
    
    
    
    assign out_byte = out;
    assign done = check&(cs==STOP);
    // Modify FSM and datapath from Fsm_serialdata

    // New: Add parity checking.

endmodule
