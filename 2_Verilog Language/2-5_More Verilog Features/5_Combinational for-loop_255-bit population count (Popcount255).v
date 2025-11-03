module top_module( 
    input [254:0] in,
    output [7:0] out );
    
    always@(*)begin
        out[7:0] = 8'b0;
        
        for (int i=0; i<255; i++)begin
            if(in[i] == 1'b1)
                out = out + 1'b1;
            else
            	out = out + 1'b0;
        end
    end
    

endmodule


