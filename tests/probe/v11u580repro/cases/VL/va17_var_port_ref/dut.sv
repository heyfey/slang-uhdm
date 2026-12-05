// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output var logic b, inout wire c);
  assign b = a;
endmodule
module top(input logic x, output logic y, z, inout wire w1, w2);
  if (1) begin : g
    leaf u(.a(x), .b(y), .c(w1));
  end
  leaf u2(.a(x), .b(z), .c(w2));
endmodule
