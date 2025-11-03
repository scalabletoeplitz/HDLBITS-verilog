module top_module ( 
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y );
    
    wire w1,w2 ,w3 ,w4 ,w5 ,w6 ,w7 ,w8 ,w9 ,w10 ,w11 ,w12 ,w13 ,w14 ,w15 ,w16 ,w17;
    
    assign w1 = p2a, w2 = p2b, w3 = p2c, w4 = p2d;
    assign w5 = w1 & w2;
    assign w6 = w3 & w4;
    assign w7 = w5 | w6;
    assign p2y= w7;
    
    assign w8 = p1a, w9 = p1b, w10 = p1c, w11 = p1d, w12 = p1e, w13 = p1f;
    assign w14 = w8 & w9 & w10;
    assign w15 = w11 & w12 & w13;
	assign w16 = w14 | w15;
    assign p1y = w16;

endmodule
