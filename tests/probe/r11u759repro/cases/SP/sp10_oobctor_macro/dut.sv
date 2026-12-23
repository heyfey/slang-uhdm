`define DECL(TYPE) res#(TYPE) r;
package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    `DECL(int)
    r = null;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
