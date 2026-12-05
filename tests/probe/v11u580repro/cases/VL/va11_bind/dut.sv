// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module chk(input logic a);
endmodule
module dut(input logic x, output logic y);
  assign y = x;
endmodule
module top(input logic x, output logic y, z);
  if (1) begin : g
    chk u(.a(x));
  end
  dut d(.x(x), .y(y));
  assign z = x;
endmodule
bind dut chk cb(.a(x));
