module top_module(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
); 

    always@(posedge clk)begin
        if(load)
            q <= data;
        else begin
            q[0] <= q[0];
            q[511] <= q[511]^q[510] | q[510];
            for (int i=1;i<511;i++)
                q[i] <= q[i]^q[i-1] | q[i-1]&(~q[i+1]);  // 對真值表作卡諾圖得到(p,q,r) = ~qr + q~r +p~r
        end												  //                          = q^r +p~r {q^r + p!r}
    end
    
endmodule
