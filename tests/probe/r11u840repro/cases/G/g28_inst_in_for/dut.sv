module sub (output logic [31:0] y);
  for (genvar k = 0; k < 1; k++) begin
    always_comb y = $bits(y)'(k);
  end
endmodule
module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    sub u (.y(a[i]));
  end
  assign o = a;
endmodule
