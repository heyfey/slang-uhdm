interface ifc (input logic clk); logic a; endinterface
package t; typedef virtual ifc vt_t; endpackage
module top; import t::*; logic x; int n;
  initial begin vt_t g; repeat (2) if (g == null) x = 1; end
endmodule
