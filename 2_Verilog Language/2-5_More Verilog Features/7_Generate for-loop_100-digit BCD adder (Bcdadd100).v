module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    wire [99:0] next2cout;
    genvar i;
    
    generate
        bcd_fadd BCD_1digit (a[3:0], b[3:0], cin, next2cout[0],sum[3:0]);
        
        for(i=4;i<400;i=i+4)begin: bcd_adder_inst
            bcd_fadd bcd_100_digit (a[i+3:i],
                                    b[i+3:i],
                                    next2cout[i/4-1],
                                    next2cout[i/4],
                                    sum[i+3:i]);
        end
    endgenerate
    
    assign cout = next2cout[99];
    
endmodule
