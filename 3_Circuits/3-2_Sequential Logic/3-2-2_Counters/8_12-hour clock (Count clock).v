module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss); 
    
reg [3:0] ss_l,ss_h,mm_l,mm_h,hh_l,hh_h;
    
    always @(posedge clk) begin
        if(reset)
            ss_l <= 0;
        else if(~ena);
        else if(ss_l<4'd9)
            ss_l <= ss_l+1;
        else if(ss_l == 4'd9)
            ss_l <= 0;
    end
    
    always @(posedge clk) begin
        if(reset)
            ss_h <= 0;
        else if(~ena);
        else if(ss_l==4'd9&&ss_h<4'd5)
            ss_h <= ss_h +1;
        else if(ss_h == 4'd5&&ss_l == 4'd9)
            ss_h <= 0;
    end
    
    always @(posedge clk) begin
        if(reset)
            mm_l <= 0;
        else if(ss_h==4'd5&&ss_l == 4'd9&&mm_l<4'd9)
            mm_l <= mm_l +1;
        else if(ss_h==4'd5&&ss_l == 4'd9&&mm_l == 4'd9)
            mm_l <= 0;
    end
    
    always @(posedge clk) begin
        if(reset)
            mm_h <= 0;
        else if(ss_l == 4'd9&&ss_h == 4'd5&&mm_l==4'd9&&mm_h<4'd5)
            mm_h <= mm_h +1;
        else if(ss_l == 4'd9&&ss_h == 4'd5&&mm_h == 4'd5&&mm_l == 4'd9)
            mm_h <= 0;
    end
    
    always @(posedge clk) begin
        if(reset)
            hh_l <= 2;
        else if((ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd0&&hh_l<4'd9)||(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd1&&hh_l<4'd2))
            hh_l <= hh_l +1;
        else if(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd0&&hh_l==4'd9)
            hh_l <= 0;
        else if(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd1&&hh_l==4'd2)
            hh_l <= 1;
    end
    
    always @(posedge clk) begin
        if(reset)begin
            hh_h <= 1;
            pm <= 1'b0;
        end
        else if(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd0&&hh_l==4'd9)
            hh_h <= hh_h + 1;
        else if(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd1&&hh_l==4'd2)begin
            hh_h <= 0;
        end
        if(ss_l==4'd9&&ss_h==4'd5&&mm_h == 4'd5&&mm_l == 4'd9&&hh_h==4'd1&&hh_l==4'd1)begin
            pm <= ~pm;
        end
    end
        
    
    //assign ss = {ss_h,ss_l};
    //assign mm = {mm_h,mm_l};
    //assign hh = {hh_h,hh_l};
    
    assign {hh, mm, ss} = {{hh_h,hh_l}, {mm_h,mm_l}, {ss_h,ss_l}};

endmodule
