module top_module(
    input clk,
    input areset,    // Asynchronous reset to OFF
    input j,
    input k,
    output out); //  

    parameter OFF=0, ON=1; 
    reg state, next_state;

    // In summary, this case statement defines the next state (next_state) based on the current state (state).
    // It specifies the conditions for transitioning between the OFF and ON states and provides a default case 
    // to handle any other states that might be encountered.
    always @(*) begin
        // State transition logic
        case (state)
            OFF: next_state = j; 
            ON: next_state = ~k;
            default: next_state = OFF;
        endcase
    end

    always @(posedge clk, posedge areset) begin
        // State flip-flops with asynchronous reset
        if(areset)
        	state = OFF;
        else
            state = next_state;
    end

    // Output logic
            assign out = (state == ON);

endmodule


/*
module top_module (
	input clk,
	input j,
	input k,
	input areset,
	output out
);
	parameter A=0, B=1;
	reg state;
	reg next;
    
    always_comb begin
		case (state)
			A: next = j ? B : A;
			B: next = k ? A : B;
		endcase
    end
    
    always @(posedge clk, posedge areset) begin
		if (areset) state <= A;
        else state <= next;
	end
		
	assign out = (state==B);

	
endmodule
*/
