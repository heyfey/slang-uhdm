module top (input logic [3:0] a [3], input logic [7:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    wire n;
    buf g0 (n, $bits(a[i])'(b[0]));
  end
endmodule
