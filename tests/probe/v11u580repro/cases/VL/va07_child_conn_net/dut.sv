// § defPortLowConnRepNet580 — def-view HighConn of a child (ref_module, instance array, interface instance) binds the definition's own net: the keyed fix
module leaf(input logic a, output logic b);
  assign b = a;
endmodule
module mid(input logic x, output logic y);
  logic w;
  assign w = x;
  leaf c(.a(w), .b(y));
endmodule
module top(input logic x, output logic y, z);
  if (1) begin : g
    mid u(.x(x), .y(y));
  end
  mid u2(.x(x), .y(z));
endmodule
