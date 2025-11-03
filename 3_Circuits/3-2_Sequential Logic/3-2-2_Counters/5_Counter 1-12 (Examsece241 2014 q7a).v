module top_module (
    input clk,
    input reset,
    input enable,
    output [3:0] Q,
    output c_enable,
    output c_load,
    output [3:0] c_d
); //

    assign c_enable = enable;
    assign c_load = reset | (enable==1'b1 & Q == 4'd12);
    assign c_d = (c_load)?1'b1:1'b0;
    
    count4 the_counter (.clk(clk), 
                        .enable(c_enable), 
                        .load(c_load), 
                        .d(c_d),				 //input [3:0] d,
                        .Q(Q));

    
 
endmodule
