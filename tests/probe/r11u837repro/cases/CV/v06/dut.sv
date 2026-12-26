module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  int a = 3;
  task t; a = 7; endtask
  assign o = a;
endmodule
