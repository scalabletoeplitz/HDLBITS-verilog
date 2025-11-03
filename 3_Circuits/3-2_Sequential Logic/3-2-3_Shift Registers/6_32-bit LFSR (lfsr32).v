module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'h1
    output [31:0] q
); 
    always@(posedge clk)begin
        if(reset)
            q <= 32'h1;
        else
            q <= {q[0],q[31-:9],q[22]^q[0],q[21-:19],q[2]^q[0],q[1]^q[0]}; // q[31-:9] 代表第31個位置往後推9個位置 等於 q[31:23]
    end
endmodule
