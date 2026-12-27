module top(output logic [127:0] o);
  logic [1:0][1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin : gi
    for (genvar j = 0; j < 2; j++) begin : gj
      always_comb a[i][j] = $bits(a[i][j])'(i+j);
    end
  end
  assign o = a;
endmodule
