interface bus(input logic clk, input logic [3:0] d);
  logic [3:0] r;
endinterface
module sub(input logic clk, input logic [3:0] d, output logic q);
  assign q = ^d & clk;
endmodule
module top(input logic clk, input logic [3:0] d, output logic q);
  bus b1(.*);
  bus b2(.clk, .*);
  bus b3(.d(d), .*);
  sub s1(.*);
endmodule
