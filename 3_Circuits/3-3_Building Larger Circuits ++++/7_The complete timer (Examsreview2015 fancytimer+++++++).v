module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,//输出当前剩余时间
    output counting,
    output done,
    input ack );//与上一题目相比，shift_ena不需要输出！

    parameter S = 0, S1 = 1, S2 = 2, S3 = 3, B0 = 4, B1 = 5, B2 = 6, B3 = 7, COUNT = 8, WAIT = 9;

    reg[3:0] state, next_state;
    reg[3:0] delay;
    reg[13:0] cnt_delay;//根据这个保持counting为1
    wire done_counting;
    wire shift_ena;//与上一题目相比，shift_ena不需要输出！

    //状态机第一部分
    always@(posedge clk)begin
        if(reset)
            state <= S;
        else
            state <= next_state;
    end

    //状态机的第二部分，状态机和上一题目的一致！
    always@(*)begin
        case(state)
            S:next_state=data?S1:S;
            S1:next_state=data?S2:S;
            S2:next_state=data?S2:S3;
            S3:next_state=data?B0:S;
            B0:next_state=B1;
            B1:next_state=B2;
            B2:next_state=B3;
            B3:next_state=COUNT;
            COUNT:next_state=done_counting?WAIT:COUNT;
            WAIT:next_state=ack?S:WAIT;
        endcase
    end

    //shift_ena和上一题目的一致，就是不需要输出
    //shift_ena拉高，表示已经检测到1101
    //后面就开始使用移位寄存器采取count数据，
    assign shift_ena = (state == B0 || state == B1 || state == B2 || state == B3);


    //使用移位寄存器采取count数据，
    always@(posedge clk)begin
        if(reset)
            delay <= 0;
        else if(shift_ena)
            delay <= {delay[2:0], data};            
    end

    //使用计数器，控制counting状态
    always@(posedge clk)begin
        if(reset)
            cnt_delay <= 0;
        else
            case(state)
                COUNT:cnt_delay <= cnt_delay + 1;
                default:cnt_delay <= 0;
            endcase
    end

   //好好理解此处的题意   
    assign done_counting = (cnt_delay == (delay + 1) * 1000 - 1);
    assign count = delay - cnt_delay / 1000;
    assign counting = state == COUNT;
    assign done = state == WAIT;

endmodule
