module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  integer a = 3;
  task tk; a = 5; endtask
  initial tk();
  assign o = a;
endmodule
