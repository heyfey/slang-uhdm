package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    extern function T f();
  endclass
  function T C::f();
    f = 0;
    f = f + 1;
  endfunction
endpackage
module top;
endmodule
