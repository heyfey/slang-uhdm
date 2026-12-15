package p;
  class g #(type T=int);
    int y;
    int x;
    extern function void f();
  endclass
  function void g::f();
    T l; l.h(this);
  endfunction
endpackage
module top; endmodule
