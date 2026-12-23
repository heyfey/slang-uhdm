// § defPortLowConnRepNet580 — def-view HighConn of a child (ref_module, instance array, interface instance) binds the definition's own net: the keyed fix
module leaf(input logic a, output logic b);
  assign b = a;
endmodule
module mid(input logic [1:0] x, output logic [1:0] y);
  logic [1:0] w;
  assign w = x;
  leaf c[1:0](.a(w), .b(y));
endmodule
module top(input logic [1:0] x, output logic [1:0] y, z);
  if (1) begin : g
    mid u(.x(x), .y(y));
  end
  mid u2(.x(x), .y(z));
endmodule
