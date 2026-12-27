module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  always_comb a[0] = $bits(logic [7:0])'(1);
  always_comb a[1] = 0;
  assign o = a;
endmodule
