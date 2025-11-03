module top_module (
    input clk,
    input d, 
    input r,   // synchronous reset
    output q);

    always@(posedge clk)begin //同步重置就是這樣寫: always@(posedge clk)
        if (r)				  //同步重置就是這樣寫: always@(posedge clk or posedge rstn)
            q <= 0;
        else
            q <= d;
    end
    
endmodule
