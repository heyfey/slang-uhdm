package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    extern function T f();
    extern function T g();
  endclass
  function T C::f();
    f = 0;
  endfunction
  function T C::g();
    g = 1;
  endfunction
endpackage
module top;
endmodule
