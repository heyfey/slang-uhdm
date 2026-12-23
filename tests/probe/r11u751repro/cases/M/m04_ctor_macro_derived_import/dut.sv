`define M begin int x; x = 1; end
package p;
  class c;
    extern function new();
  endclass
  function c::new();
    int a;
    `M
    begin int d; d = 1; end
  endfunction
endpackage
module top;
  import p::*;
  class s extends c;
  endclass
  s h;
endmodule
