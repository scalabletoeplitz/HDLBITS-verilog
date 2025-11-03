module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah ); 

    reg [1:0] cs, ns;
    reg [2:0] out;
    parameter L='d0,  R='d1,
    		  FL='d2, FR='d3;
 	assign {walk_left,walk_right,aaah} = out ;
    
    always@(posedge clk or posedge areset)begin
        if(areset)
            cs <= L;
        else
            cs <= ns;
    end
    
    always@(*)begin 
        case(cs)
            L:  ns = ground?(bump_left?R:L):FL;
            R:  ns = ground?(bump_right?L:R):FR;
            FL: ns = ground?L:FL;
            FR: ns = ground?R:FR;
        endcase
    end
    
    always@(posedge clk or posedge areset)begin 
        if(areset)
            out <= 3'b100;
        else
            case(ns)
            	 L: out <= 3'b100;
                FL: out <= 3'b001;
                 R: out <= 3'b010;
                FR: out <= 3'b001;
            endcase
    end
    
endmodule
