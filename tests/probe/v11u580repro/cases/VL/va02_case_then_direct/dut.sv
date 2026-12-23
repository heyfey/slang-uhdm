// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic a, output logic b);
  assign b = ~a;
endmodule
module top #(parameter int S = 1)(input logic x, output logic y, z);
  case (S)
    1: begin : c1 leaf u(.a(x), .b(y)); end
    default: begin : c0 assign y = x; end
  endcase
  leaf u2(.a(x), .b(z));
endmodule
