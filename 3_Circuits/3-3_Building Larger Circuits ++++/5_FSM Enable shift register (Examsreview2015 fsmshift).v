module top_module (
    input clk,
    input reset,      // Synchronous reset
    output shift_ena);

    reg[1:0]cnt;
    
    always@(posedge clk)begin 
        if(reset)begin
            cnt<='d0;
            shift_ena<='d1;
        end else begin 
            cnt<=(cnt<'d4)?cnt+'d1:'d0;
            if(cnt=='d3)
                shift_ena<='d0;
            else
                shift_ena<=shift_ena;
        end
    end
    
    /*reg ps,ns;
    reg [2:0] cnt;
    
    always@(posedge clk)begin 
        if(reset)begin
        	ps<='d1;
            cnt<='d1;
        end else begin
        	ps<=ns;
            cnt<=cnt+'d1;
        end
    end
    
    always@(*)begin 
        case(ps)
            'd0:begin ns<='d0; shift_ena<='d0; end
            'd1:begin if(cnt<5) end
            
        endcase
    end*/
    
endmodule
