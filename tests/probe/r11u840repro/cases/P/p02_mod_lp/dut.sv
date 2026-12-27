module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  localparam int K = 0;
  always_comb begin : b
    a[K] = $bits(a[K])'(1);
    a[1] = 0;
  end
  assign o = a;
endmodule
