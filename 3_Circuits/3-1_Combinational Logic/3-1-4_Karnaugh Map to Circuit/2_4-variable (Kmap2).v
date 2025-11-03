module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  ); 
    
    assign out = (~a & ~c & ~d)|(~a & ~d)|(~b & ~c)|(b & c & d)|(a & ~b & d);

endmodule
