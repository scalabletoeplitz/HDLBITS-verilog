module top_module (
    input a,
    input b,
    input c,
    input d,
    output q );//

    assign q = (b|a)&(d|c); // Fix me 
                            // q = BD +BC + AD + AC
                            //   = (B+A)(D+C)
                            //   = (b|a)&(d|c)
endmodule
