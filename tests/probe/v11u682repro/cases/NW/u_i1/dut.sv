module c (input logic [7:0] x, output wire [7:0] wa);
  wire [7:0] n = $bits('h1);
  assign wa = n;
endmodule
module top(input logic [7:0] x, output wire [7:0] a);
  c u1(x, a);
endmodule
