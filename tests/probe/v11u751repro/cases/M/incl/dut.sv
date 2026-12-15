`define M1 begin u::ro _l_; _l_ = null; end
package u;
  class ro; endclass
endpackage
package p;
  class c;
    extern function new();
  endclass
`include "c_impl.svh"
endpackage
module top; endmodule
