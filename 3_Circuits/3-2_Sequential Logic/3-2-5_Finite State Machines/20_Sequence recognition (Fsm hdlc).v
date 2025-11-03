module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err);
    
    parameter none='d0,one='d1, two='d2, three='d3, four='d4, five='d5, six='d6, 
    		  error='d7, Discard='d8, Flag='d9;
    reg [3:0] cs,ns;
    
    
    always@(posedge clk)begin 
        if(reset)
            cs <= none;
        else 
            cs <= ns;
    end
    
    always@(*)begin 
        case(cs)
            none: ns=in?one:none;
            one: ns=in?two:none;
            two: ns=in?three:none;
            three: ns=in?four:none;
            four: ns=in?five:none;
            five: ns=in?six:Discard;
            six: ns=in?error:Flag;
            error: ns=in?error:none;
            Discard: ns=in?one:none;
            Flag: ns=in?one:none;
        	default: ns = ns;
        endcase
    end
        
    always@(*)begin 
        disc = (cs==Discard);
        flag = (cs==Flag);
        err = (cs==error);
    end
    
    
    
endmodule

/*
module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err);
    
    parameter none=4'd0,one=4'd1,two=4'd2,three=4'd3,four=4'd4;
    parameter five=4'd5,six=4'd6,error=4'd7,discard=4'd8,flags=4'd9;
    
    reg[3:0] state,next_state;
    
    always @(posedge clk) begin
       	if(reset)begin
            state <= none;
        end
        else begin
            state <= next_state;
        end
    end
    
    always@(*)begin
        case(state)
            none:begin
                next_state = in?one:none;
            end
            one:begin
                next_state = in?two:none;
            end
            two:begin
                next_state = in?three:none;
            end
            three:begin
                next_state = in?four:none;
            end   
            four:begin
                next_state = in?five:none;
            end
            five:begin
                next_state = in?six:discard;
            end       
            six:begin
                next_state = in?error:flags;
            end                
            error:begin
                next_state = in?error:none;
            end        
            discard:begin
                next_state = in?one:none;
            end 
            flags:begin
                next_state = in?one:none;
            end 
        endcase
    end
            
	always@(*)begin
    	    disc = (state==discard);
    	    flag = (state==flags);
    	    err  = (state==error);
	end        
            
endmodule*/
