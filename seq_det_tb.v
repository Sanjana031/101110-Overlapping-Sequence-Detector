`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.04.2026 13:30:06
// Design Name: 
// Module Name: seq_det_tb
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


`timescale 1ns/1ps
module fsm_tb;
reg clk;
reg rst_;
reg in;
wire out;

fsm uut(.clk(clk),.rst_(rst_),.in(in),.out(out));

initial begin
clk=0;
forever #5 clk=~clk;
end

initial begin
rst_ = 0;
#8 rst_ = 1;
#12 in=0;
#10 in=1;
#12 in=0;
#12 in=1;
#12 in=1;
#12 in=1;
#5 in=0;
  #2 $display("time=%0t, Sequence detected", $time);

#8 in=1;
#12 in=1;
#7 in=1;
#8 in=0;
  #2 $display("time=%0t, Overlapping sequence detected", $time); //Overlapping sequence
#8 in=0;
#8 in=1;
#12 in=0;
#12 in=1;
#12 in=1;
#12 in=1;
#8 in=0;
#2 $display("time=%0t, Sequence detected", $time);
#200 $finish;
end

/*initial begin
  $dumpfile("fsm_tb.vcd");
  $dumpvars(0,fsm_tb);
end */

endmodule
