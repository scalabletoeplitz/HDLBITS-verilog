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

 
    parameter L='d0, R='d1,
              L2G='d2, R2G='d3,
              L2D='d4, R2D='d5;
    reg [2:0] cs, ns;
    wire [3:0] LRGD = {bump_left,bump_right,ground,dig};
               

    always@(posedge clk or posedge areset)begin
        if(areset)
            cs <= L;
        else
            cs <= ns;
    end
    

    /*
    always@(*)begin 
        case(cs) 
            L:ns=ground?(dig?L2G:(bump_left?R:L)):L2G;
            R:ns=ground?(dig?R2G:(bump_right?L:R)):R2G;
            L2G: ns = (LRGD[1]==1'b1)?L:L2G;
            R2G: ns = (LRGD[1]==1'b1)?R:R2G;
            R2D: ns = (LRGD[1]==1'b0)?R2G:R2D;   
            L2D: ns = (LRGD[1]==1'b0)?L2G:L2D;
        	default:ns=L;
        endcase
    end
    */

    always@(*)begin
        case(cs)
            L:begin        
                if(LRGD[1]==1'b0) //54455
                    ns = L2G;
                else if (LRGD[1:0]==2'b11)
                    ns = L2D;
                else if ((LRGD == 4'b1010) | (LRGD == 4'b1110))
                    ns = R;
                else
                    ns = L;
            end
            R:begin
                if (LRGD[1]==1'b0)
                    ns = R2G;
                else if (LRGD[1:0]==2'b11)
                    ns = R2D;
                else if((LRGD == 4'b0110) | (LRGD == 4'b1110))
                    ns = L;
                else
                    ns = R;
            end
            L2G: ns = (LRGD[1]==1'b1)?L:L2G;
            L2D: ns = (LRGD[1]==1'b0)?L2G:L2D;
            R2G: ns = (LRGD[1]==1'b1)?R:R2G;
            R2D: ns = (LRGD[1]==1'b0)?R2G:R2D;
            default: ns = L;
        endcase
    end
 
      /* 錯誤
    always@(posedge clk or posedge areset)begin
        if (areset)
            out_LRAD <= 4'b1000;
        else
            case(ns)
            	L: out_LRAD <= 4'b1000;
                R: out_LRAD <= 4'b0100;
                R2G: out_LRAD <= 4'b0010;
                L2G: out_LRAD <= 4'b0010;
                R2D: out_LRAD <= 4'b0001;
                L2D: out_LRAD <= 4'b0001;
            endcase
    end
   */
    assign walk_left = (cs == L);
    assign walk_right = (cs == R);
    assign aaah = (cs == R2G) | (cs == L2G);
    assign digging = (cs == R2D) | (cs == L2D);
   
    
    
endmodule
