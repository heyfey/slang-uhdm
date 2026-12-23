package p;
  class r;
    function void h(int a); endfunction
  endclass
  class g #(type T=r);
    protected T m;
    int x;
    extern function void f();
  endclass
  function void g::f();
    m.h(this);
  endfunction
endpackage
module top; endmodule
