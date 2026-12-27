module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  always_comb begin : b
    localparam int K = 0;
    a[K] = $bits(a[K])'(1);
    a[1] = 0;
  end
  assign o = a;
endmodule
