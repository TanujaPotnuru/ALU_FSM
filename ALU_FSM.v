`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/20/2026 01:01:29 AM
// Design Name: 
// Module Name: ALU_FSM
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU_FSM(input clk,rst,set,input [3:0] a,b, input [2:0]sel,output reg [7:0]y );
parameter idle=2'b00;
parameter load_in=2'b01;
parameter execute=2'b11;
parameter load_op=2'b10;
reg [1:0] state,n_state;
reg [3:0] a_reg,b_reg;
reg [2:0] sel_reg;
always @(posedge clk or posedge rst) begin
if(rst)
state<= idle;
else
state<= n_state;
end

always @(posedge clk or posedge rst) begin
if(rst) begin
a_reg<=4'd0;
b_reg<=4'd0;
sel_reg<=2'd0;
y<=7'd0;
end
else begin
case(state) 
load_in: begin
a_reg<=a;
b_reg<=b;
end
load_op:
sel_reg<=sel;
execute:
begin
case(sel) 
3'b000:y<=a_reg+b_reg;
3'b001:y<=a_reg-b_reg;
3'b010:y<=a_reg*b_reg;
3'b011: begin
if(b_reg !=0)
y<=a_reg/b_reg;
else
y<=8'hFF;
end
3'b100: y<= a_reg & b_reg;
3'b101:y<= a_reg | b_reg;
3'b110: y<= a_reg ^ b_reg;
3'b111: y<= ~a_reg;
default:y<= 8'd0;
endcase
end
endcase
end
end
always @(*) begin
case(state)
idle:
begin
if(set)
n_state=load_in;
else
n_state=idle;
end
load_in: n_state= load_op;
load_op: n_state = execute;
execute: n_state = idle;
default:n_state=idle;
endcase
end






endmodule
