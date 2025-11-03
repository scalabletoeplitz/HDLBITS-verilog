module top_module(
    input clk,
    input areset,  // async active-high reset to zero
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q); 
    /*
			areset: Resets shift register to zero.
			load: Loads shift register with data[3:0] instead of shifting.
			ena: Shift right (q[3] becomes zero, q[0] is shifted out and disappears).
			q: The contents of the shift register.
    */
    
    always@(posedge clk or posedge areset)begin
        if(areset)
            q<=0;
        else if(load)
            q<=data;
        else if(ena)
            q<=q>>1;  //根據題目要求敘述 該動作為右移1-bit  
    end
    				/*
                    右移一位：
                    Input:  1 1 0 1 1 0 1 0
                    Output: 0 1 1 0 1 1 0 1

                    再右移一位：
                    Input:  1 1 0 1 1 0 1 0
                    Output: 0 0 1 1 0 1 1 0

                    再右移一位：
                    Input:  1 1 0 1 1 0 1 0
                    Output: 0 0 0 1 1 0 1 1
					*/
endmodule
