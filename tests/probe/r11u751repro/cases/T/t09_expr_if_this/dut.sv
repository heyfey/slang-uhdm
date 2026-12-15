package p;
  class g #(type T=int);
    protected T m;
    int x;
    extern function void f();
  endclass
  function void g::f();
    if (m.h(this)) x = 1;
  endfunction
endpackage
module top; endmodule
