module top(output logic [95:0] o);
  logic [2:0][31:0] a;
  for (genvar i = 0; i < 3; i++) begin
    always_comb a[i] = $bits(a[i])'(i);
  end
  assign o = a;
endmodule
