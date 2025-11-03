module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);

    parameter A='d0, B='d1, C='d2, D='d3;
    reg [2:0] ps,ns;
    reg [1:0] cnt;
    
    always@(posedge clk)
        if(reset) ps<=A;
    	else ps<=ns;
    
     
    always@(*)
        case(ps)
            A: ns=s?B:A;
            B: ns=C;
            C: ns=D;
            D: ns=B;
            default: ns=A;
       endcase
    
    
    always@(posedge clk)
        case(ps)
        	B: cnt<=w;
            C: cnt<=w?cnt+'d1:cnt;
            D: cnt<=w?cnt+'d1:cnt;
            default:cnt<='d0;
        endcase
    
    assign z = ((ps==B)&&(cnt=='d2));
    
    
    
    /*
    always@(posedge clk)begin 
        if(reset) cnt<='d0;
        else if(cnt =='d2) cnt<='d0;
        else if(ns==B)cnt<=cnt+'b1;
    end*/
    /*
    always@(posedge clk)begin 
        if(reset)begin w1<='d0;w2<='d0; end
        else if(ns==B)begin w1<=w; w2<=w1;end
        else begin w1<='d0;w2<='d0; end
    end*/
   
    
   
    
    /*
    always@(*)begin 
        case(ps)
            A: if(s==1)begin z<='b0; ns=B;end
            else begin z<='b0; ns=A; end
            B: if(w)begin z<='b1; ns=B; end
            else begin z<='b0; ns=B; end
            default: ns=ns;
        endcase
    end*/
    
    
endmodule
