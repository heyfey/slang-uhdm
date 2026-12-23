module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic d, output logic q);
  parameter Q = 2;
  if (Q == 1) assign q = d;
  else if (Q == 2) dff r(.clk(clk), .d(d), .q(q));
endmodule
