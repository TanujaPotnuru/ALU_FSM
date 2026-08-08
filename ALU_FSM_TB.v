`timescale 1ns / 1ps

module ALU_FSM_TB;

    reg clk;
    reg rst;
    reg set;
    reg [3:0] a;
    reg [3:0] b;
    reg [2:0] sel;

    wire [7:0] y;

    ALU_FSM dut (
        .clk(clk),
        .rst(rst),
        .set(set),
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    always #5 clk = ~clk;


    initial begin

        clk = 0;
        rst = 1;
        set = 0;
        a   = 0;
        b   = 0;
        sel = 0;

        // RESET
        #10;
        rst = 0;
        
        // TEST 1 : ADD
        // 5 + 3 = 8
        a   = 4'd5;
        b   = 4'd3;
        sel = 3'b000;

        set = 1;
        #10;        // IDLE -> LOAD_IN
        set = 0;
        #10;        // LOAD_IN -> LOAD_OP
        #10;        // LOAD_OP -> EXECUTE
        #10;        // EXECUTE -> IDLE

        // TEST 2 : SUB
        // 9 - 2 = 7
        a   = 4'd9;
        b   = 4'd2;
        sel = 3'b001;
        set = 1;
        #10;
        set = 0;
        #30;

        // TEST 3 : MUL
        // 7 * 3 = 21
        a   = 4'd7;
        b   = 4'd3;
        sel = 3'b010;
        set = 1;
        #10;
        set = 0;
        #30;

        // TEST 4 : DIV
        // 12 / 3 = 4
        a   = 4'd12;
        b   = 4'd3;
        sel = 3'b011;
        set = 1;
        #10;
        set = 0;
        #30;
        
        // TEST 5 : AND
        // 1100 & 1010 = 1000
        a   = 4'b1100;
        b   = 4'b1010;
        sel = 3'b100;
        set = 1;
        #10;
        set = 0;
        #30;
        
        // TEST 6 : OR
        // 1100 | 1010 = 1110
        a   = 4'b1100;
        b   = 4'b1010;
        sel = 3'b101;
        set = 1;
        #10;
        set = 0;
        #30;

        // TEST 7 : XOR
        // 1100 ^ 1010 = 0110
        a   = 4'b1100;
        b   = 4'b1010;
        sel = 3'b110;
        set = 1;
        #10;
        set = 0;
        #30;

        // TEST 8 : NOT
        // ~0101 = 1010
        a   = 4'b0101;
        b   = 4'b0000;
        sel = 3'b111;
        set = 1;
        #10;
        set = 0;
        #30;

        // TEST 9 : DIVIDE BY ZERO
        a   = 4'd10;
        b   = 4'd0;
        sel = 3'b011;
        set = 1;
        #10;
        set = 0;
        #30;

        $finish;
    end
endmodule