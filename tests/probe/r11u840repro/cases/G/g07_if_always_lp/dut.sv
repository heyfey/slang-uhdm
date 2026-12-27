module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  if (1) begin : g
    localparam int K = 0;
    always_comb a[K] = $bits(a[K])'(1);
  end
  always_comb a[1] = 0;
  assign o = a;
endmodule
