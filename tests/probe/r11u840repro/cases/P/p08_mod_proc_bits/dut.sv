module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
  end
  always_comb a[0] = $bits(a[0])'(0);
  always_comb a[1] = $bits(a[0])'(1);
  assign o = a;
endmodule
