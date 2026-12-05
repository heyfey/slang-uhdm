// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output logic b);
  if (1) begin : gb
    wire a;
    assign a = 1'b0;
  end
  assign b = a;
endmodule
module top(input logic x, output logic y, z);
  if (1) begin : g
    leaf u(.a(x), .b(y));
  end
  leaf u2(.a(x), .b(z));
endmodule
