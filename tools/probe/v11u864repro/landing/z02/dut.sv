module leaf(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module top(input logic clk, input logic d, output logic [0:1] q);
  leaf u [0:1] (.q(q), .*);
endmodule
