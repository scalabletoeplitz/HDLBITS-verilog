module top_module (
    input a, b, c, d, e,
    output [24:0] out );//

    // The output is XNOR of two vectors created by 
    // concatenating and replicating the five inputs.
    // assign out = ~{ ... } ^ { ... };
    
    //method 1
    /* 
    assign out[24:20] = ~{5{a}} ^ {a, b, c, d, e} ;
    assign out[19:15] = ~{5{b}} ^ {a, b, c, d, e} ;
    assign out[14:10] = ~{5{c}} ^ {a, b, c, d, e} ;
    assign out[9:5] = ~{5{d}} ^ {a, b, c, d, e} ;
    assign out[4:0] = ~{5{e}} ^ {a, b, c, d, e} ;
    */
    
    //method 2
    // This could be done on one line:
	// assign out = ~{ {5{a}}, {5{b}}, {5{c}}, {5{d}}, {5{e}} } ^ {5{a,b,c,d,e}};
    
    //method 3 
    wire [24:0] top, bottom;
	assign top    = { {5{a}}, {5{b}}, {5{c}}, {5{d}}, {5{e}} };
	assign bottom = {5{a,b,c,d,e}};
	assign out = ~top ^ bottom;	// Bitwise XNOR

endmodule
