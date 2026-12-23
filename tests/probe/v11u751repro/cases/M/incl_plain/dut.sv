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
