module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    
    //reg [3:0] units, tens, hudreds, thousands;
    reg [3:0] units;
  reg [3:0] tens;
   reg [3:0] hudreds;
    reg [3:0] thousands;
    always@(posedge clk)begin
        if(reset || units == 4'd9)
            units <= 4'b0;
        else 
    		//units <= units + 1'b1;
            units++;
    end
    
    always@(posedge clk)begin
        if(reset || (units == 4'd9 && tens == 4'd9))
            tens <= 4'b0;
        else if(units == 4'd9)
      		//tens <= tens + 1'b1;	
        	tens++;
    end
    
    always@(posedge clk)begin
        if(reset || (units == 4'd9 && tens == 4'd9 && hudreds == 4'd9))
            hudreds <= 4'b0;
        else if (units == 4'd9 && tens == 4'd9)
     		//hudreds <= hudreds+ 1'b1;
        	hudreds++;
    end
    
    always@(posedge clk)begin
        if(reset || (units==4'd9 && tens==4'd9 && hudreds==4'd9 && thousands== 4'd9))
            thousands <= 4'b0;
        else if (units == 4'd9 && tens == 4'd9 && hudreds==4'd9)
      		//thousands <= thousands + 1'b1;
            thousands++;
    end

    
    assign ena [1]= (units==4'd9)?1:0;
    assign ena [2]= (units == 4'd9 && tens == 4'd9)?1:0;
    assign ena [3]= (units == 4'd9 && tens == 4'd9 && hudreds == 4'd9)?1:0;
    
    assign q = {thousands, hudreds, tens, units};
    
endmodule
