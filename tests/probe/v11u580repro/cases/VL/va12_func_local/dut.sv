// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output logic b);
  function automatic logic f(input logic i);
    logic a;
    a = ~i;
    return a;
  endfunction
  assign b = f(a);
endmodule
module top(input logic x, output logic y, z);
  if (1) begin : g
    leaf u(.a(x), .b(y));
  end
  leaf u2(.a(x), .b(z));
endmodule
