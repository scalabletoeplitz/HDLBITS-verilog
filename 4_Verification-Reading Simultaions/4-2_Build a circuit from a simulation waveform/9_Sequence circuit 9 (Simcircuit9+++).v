module top_module (
    input clk,
    input a,
    output [3:0] q );

    always@(posedge clk)
        if(a)q<='d4;
        else if(q=='d6)
        q<='d0;
        else
            q<=q+'d1;
    
endmodule

