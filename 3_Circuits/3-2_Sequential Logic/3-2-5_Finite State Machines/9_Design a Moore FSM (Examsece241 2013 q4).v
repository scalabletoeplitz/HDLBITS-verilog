module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 
    
 
    reg [2:0] current_state, next_state;
    parameter S0=0, 
    		  S1=1, S2=2, // S1 -> dfr=0, S2 -> dfr=1
    		  S3=3, S4=4, // S3 -> dfr=0, S4 -> dfr=1
    		  S5=5;

    
    always@(posedge clk )begin
    	if(reset)
    		current_state <= S0;
    	else
    		current_state <= next_state;	
    end
    
    always@(*)begin
        case(current_state)
            S0: next_state <= s[1]?S1:S0;
            S1: next_state <= s[2]?S3:(s[1]?S1:S0);
            S2: next_state <= s[2]?S3:(s[1]?S2:S0);
            S3: next_state <= s[3]?S5:(s[2]?S3:S2);
            S4: next_state <= s[3]?S5:(s[2]?S4:S2);
            S5: next_state <= s[3]?S5:S4;
            default: next_state <= S0;
        endcase
    end
    


    // output
    // {nominal, supplemental} = {(fr1,fr2,fr3), dfr}
    always@(*)begin 
        case(current_state)
            S0: {fr1,fr2,fr3,dfr} = 4'b1111;
            S1: {fr1,fr2,fr3,dfr} = 4'b1100;
            S2: {fr1,fr2,fr3,dfr} = 4'b1101;
            S3: {fr1,fr2,fr3,dfr} = 4'b1000;
            S4: {fr1,fr2,fr3,dfr} = 4'b1001;
            S5: {fr1,fr2,fr3,dfr} = 4'b0000;
            default: {fr1,fr2,fr3,dfr} = 'x; 
        endcase
    end
    
 
endmodule

