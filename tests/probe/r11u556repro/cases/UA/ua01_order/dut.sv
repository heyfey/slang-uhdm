// order: body vars, ports, two unit vars written in reverse name order
string zz = "Z";
int aa = 1;
module top(input logic clk, output logic o);
  logic b;
  initial $display("%s %0d", zz, aa);
  assign o = b;
  logic c;
endmodule
