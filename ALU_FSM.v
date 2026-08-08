`timescale 1ns / 1ps

module ALU_FSM (
    input        clk,
    input        rst,
    input        set,
    input  [3:0]  a,
    input  [3:0]  b,
    input  [2:0]  sel,
    output reg [7:0] y
);

    localparam IDLE     = 2'b00;
    localparam LOAD_IN  = 2'b01;
    localparam LOAD_OP  = 2'b10;
    localparam EXECUTE  = 2'b11;

    reg [1:0] state, next_state;

    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg [2:0] sel_reg;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            state   <= IDLE;
            a_reg   <= 4'd0;
            b_reg   <= 4'd0;
            sel_reg <= 3'd0;
            y       <= 8'd0;
        end

        else begin

            state <= next_state;

            case (state)

                LOAD_IN: begin
                    a_reg <= a;
                    b_reg <= b;
                end

                LOAD_OP: begin
                    sel_reg <= sel;
                end

                EXECUTE: begin

                    case (sel_reg)

                        3'b000: begin
                            // ADD
                            y <= {4'b0000, a_reg} +
                                 {4'b0000, b_reg};
                        end

                        3'b001: begin
                            // SUB
                            y <= {4'b0000, a_reg} -
                                 {4'b0000, b_reg};
                        end

                        3'b010: begin
                            // MUL
                            y <= a_reg * b_reg;
                        end

                        3'b011: begin
                            // DIV
                            if (b_reg != 4'd0)
                                y <= a_reg / b_reg;
                            else
                                y <= 8'hFF;
                        end

                        3'b100: begin
                            // AND
                            y <= {4'b0000, (a_reg & b_reg)};
                        end

                        3'b101: begin
                            // OR
                            y <= {4'b0000, (a_reg | b_reg)};
                        end

                        3'b110: begin
                            // XOR
                            y <= {4'b0000, (a_reg ^ b_reg)};
                        end

                        3'b111: begin
                            // NOT
                            y <= {4'b0000, ~a_reg};
                        end

                        default: begin
                            y <= 8'd0;
                        end

                    endcase
                end

                default: begin
                end

            endcase
        end
    end

    always @(*) begin

        next_state = IDLE;

        case (state)

            IDLE: begin
                if (set)
                    next_state = LOAD_IN;
                else
                    next_state = IDLE;
            end

            LOAD_IN: begin
                next_state = LOAD_OP;
            end

            LOAD_OP: begin
                next_state = EXECUTE;
            end

            EXECUTE: begin
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
            end

        endcase
    end

endmodule