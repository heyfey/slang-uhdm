module c (input logic [7:0] x, output wire [7:0] wa);
  wire [7:0] n = $bits(8'h1);
  assign wa = n;
endmodule
module top(input logic [7:0] x, output wire [7:0] a [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    c u(x, a[k]);
  end
endmodule
