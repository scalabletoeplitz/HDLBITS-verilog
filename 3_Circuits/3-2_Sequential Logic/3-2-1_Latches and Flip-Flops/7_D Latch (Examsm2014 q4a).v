module top_module (
    input d, 
    input ena,
    output q);

    always@(*)begin
        if (ena)
            q <= d;
        //q <= (ena)?d:0;
    end
    
    
endmodule
