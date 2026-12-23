`include "defs.svh"
package p;
  class res #(type T=int);
    T v;
  endclass
`include "spec.svh"
  class comp;
    extern function new();
  endclass
  function comp::new();
    `RD(int)
  endfunction
endpackage
import p::*;
class env extends comp;
endclass
module top;
  env e;
  initial e = new;
endmodule
