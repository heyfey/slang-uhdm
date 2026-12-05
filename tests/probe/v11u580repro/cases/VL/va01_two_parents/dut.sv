// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output logic b);
  assign b = a;
endmodule
module p1(input logic x, output logic y);
  if (1) begin : g
    leaf u(.a(x), .b(y));
  end
endmodule
module p2(input logic x, output logic y);
  leaf u(.a(x), .b(y));
endmodule
module top(input logic x, output logic y1, y2);
  p1 i1(.x(x), .y(y1));
  p2 i2(.x(x), .y(y2));
endmodule
