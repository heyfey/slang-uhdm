module child(input logic clk, output logic [31:0] o);
  int a = 3;
  always @(posedge clk) a = a + 1;
  assign o = a;
endmodule
module top(input logic clk, input logic [3:0] x, output logic [31:0] o,
           output logic [31:0] p);
  child c1(.clk(clk), .o(o));
  child c2(.clk(clk), .o(p));
endmodule
