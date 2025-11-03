module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging ); 

    int i;
    reg [2:0] cs, ns;
    parameter LEFT  ='d1,  RIGHT ='d2,  // bump_left = 1 or bump_right =1
    		  L_DIG ='d3,  R_DIG ='d4,  // ground = 1 
    		  L_FALL='d5,  R_FALL='d6,  // ground = 0
    		  SPLAT ='d7;  				// Falling for 20 cycles is survivable.	
   										// Falling for 21 cycles causes splatter.
    
    always@(posedge clk or posedge areset)begin
        if (areset)
            cs <= LEFT;
        else if (cs == L_FALL || cs == R_FALL)begin
            i++;
        	cs <= ns;
        end else begin
        	cs <= ns;
            i <= 0;
        end
    end

    // transition
    always@(*)begin 
        case(cs)
            LEFT : ns = ground? (dig?L_DIG:(bump_left?RIGHT:LEFT)) :L_FALL;
            RIGHT: ns = ground? (dig?R_DIG:(bump_right?LEFT:RIGHT)) :R_FALL;
            L_DIG: ns = ground? L_DIG:L_FALL;
            R_DIG: ns = ground? R_DIG:R_FALL;
            L_FALL:ns = ground? (i>19?SPLAT:LEFT):cs;
            R_FALL:ns = ground? (i>19?SPLAT:RIGHT):cs;
            SPLAT: ns = SPLAT;
            default: ns = LEFT;
        endcase
    end
    
    // output
    assign walk_left = cs == LEFT;
    assign walk_right = cs == RIGHT;
    assign aaah = cs == L_FALL || cs == R_FALL;
    assign digging = cs == R_DIG || cs == L_DIG;
    
endmodule
