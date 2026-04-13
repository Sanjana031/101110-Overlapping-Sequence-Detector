`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.04.2026 13:29:10
// Design Name: 
// Module Name: seq_det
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


// "101110" Overlapping Sequence Detector (Mealy)
module fsm(
input clk,
input rst_,
input in,
output reg out
);

  parameter [2:0] S0=3'b000, S1=3'b001, S2=3'b010, S3=3'b011, S4=3'b100, S5=3'b101, S6=3'b110;
  reg [2:0] state, next_state;

//State Register
always@(posedge clk or negedge rst_) begin //Asynchronous active-low reset
	if(!rst_)
		state <= S0;
	else
		state <= next_state;
end

//Next state logic
always@(*) begin
next_state = state; 
	case(state)
		S0: next_state = (in)? S1:S0;
		S1: next_state = (in)? S1:S2;
		S2: next_state = (in)? S3:S0;
        S3: next_state = (in)? S4:S2;
        S4: next_state = (in)? S5:S2;
        S5: next_state = (in)? S1:S2;
		default: next_state = S0;
	endcase
end

//Output logic
always@(*) begin
	case(state)
	S0: out=0;
	S1: out=0;
	S2: out=0;
	S3: out=0;
	S4: out=0;
      S5: if(~in)
        out=1; //Sequence detected
      else
        out=0;
	default: out=0;
	endcase
end

endmodule
