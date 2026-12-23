// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic [1:0] x, output logic [1:0] y, z);
  if (1) begin : g
    leaf u[1:0](.a(x), .b(y));
  end
  leaf u2[1:0](.a(x), .b(z));
endmodule
