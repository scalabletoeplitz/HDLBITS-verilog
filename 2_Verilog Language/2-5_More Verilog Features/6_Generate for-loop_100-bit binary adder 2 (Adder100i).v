module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    // ((i==0)? cin:cout[i-1]): if-else寫法 判斷i==0 若true, 輸出為cin
    // ripple-carry adder: 是一個若干個全加器串列 卻 並列輸出的電路
    always@(*)begin
        for(int i = 0; i<100; i++)begin
            {cout[i],sum[i]} = a[i] + b[i] + ((i==0)? cin:cout[i-1]);
        end
    end
endmodule

/*module fA (
	input a,b,
    input cin,
    output cout,
    output sum
);
    a
    
endmodule
*/