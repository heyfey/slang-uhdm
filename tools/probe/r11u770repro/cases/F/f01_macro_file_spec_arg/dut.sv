`include "f01_defs.svh"
package p;
  class res #(type T = int);
  endclass
`include "f01_spec.svh"
  class base;
    extern function new();
  endclass
  function base::new();
    `bi(;)
  endfunction
  class mid extends base;
  endclass
endpackage
import p::*;
class C extends mid;
endclass
module top;
  C c = new;
endmodule
