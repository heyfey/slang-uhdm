package p;
  parameter int W = 8;
  class c;
    extern function void f(int a = W);
  endclass
  function void c::f(int a = W);
  endfunction
endpackage
module top;
  import p::*;
endmodule
