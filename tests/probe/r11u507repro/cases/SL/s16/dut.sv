package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    static bit first = 1;
    int k = 2;
    if (first) k = 3;
  endfunction
endpackage
module top;
  import p::*;
  c h;
endmodule
