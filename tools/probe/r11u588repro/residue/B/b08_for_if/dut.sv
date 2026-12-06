interface ifc (input logic clk); logic a; endinterface
package t; typedef virtual ifc vt_t; endpackage
module top; import t::*; logic x; int n;
  initial begin vt_t g; for (int k = 0; k < 2; k++) if (g == null) x = 1; end
endmodule
