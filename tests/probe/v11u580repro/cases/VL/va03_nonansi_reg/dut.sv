// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(a, q);
  input a;
  output q;
  reg q;
  always @(a) q = a;
endmodule
module top(input logic x, output logic y, z);
  for (genvar i = 0; i < 1; i++) begin : g
    leaf u(.a(x), .q(y));
  end
  leaf u2(.a(x), .q(z));
endmodule
