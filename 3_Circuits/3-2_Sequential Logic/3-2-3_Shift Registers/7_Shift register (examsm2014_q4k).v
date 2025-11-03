module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);

    reg [3:1] Q;
    
    always@(posedge clk)begin
        if(~resetn)begin
            {Q,out}<=0;
        end else begin
            Q[3]<=in;
            Q[2]<=Q[3];
            Q[1]<=Q[2];
            out<=Q[1];
        end
    	
    end
    
    
endmodule
