`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 

    wire w_and1, w_and2, w_or;
    
    assign w_and1 = a & b;
    assign w_and2 = c & d;
    
    assign w_or = w_and1 | w_and2;
    
    assign out = w_or;
    assign out_n = ~(w_or);
    
    
    
endmodule
