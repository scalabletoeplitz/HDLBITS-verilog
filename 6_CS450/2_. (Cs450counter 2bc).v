module top_module(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output [1:0] state
);

    parameter  SNT='d0, WNT='d1, WT='d2, ST='d3;
    
    //areset is an asynchronous reset 
    //that resets the counter to weakly not-taken (2'b01) <- WNT
    
    always@(posedge clk or posedge areset)begin 
        if(areset) state <= WNT; 	  
        else if(train_valid)begin     
            case(state)
                SNT: state<=train_taken?WNT:SNT;
                WNT: state<=train_taken?WT:SNT;
                WT: state<=train_taken?ST:WNT;
                ST: state<=train_taken?ST:WT;
                default: state<=state;
            endcase
        end else state<=state;
    end
    /*
        always@(posedge clk or posedge areset)
    begin
        if(areset)
            state <= WNT;
        else if(train_valid)begin
            case(state)
                SNT:state <= train_taken?WNT:SNT;
                WNT:state <= train_taken?WT:SNT;
                WT:state <= train_taken?ST:WNT;
                ST:state <= train_taken?ST:WT;
            endcase
        end
    end*/
    
    
    
    
endmodule
