package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    static bit first = 1;
    if (first) first = 0;
  endfunction
endpackage
module top;
  import p::*;
  initial begin c o = new; o.f(); end
endmodule
