module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  always_comb for (int k = 0; k < 2; k++) a[k] = $bits(a[k])'(k);
  assign o = a;
endmodule
