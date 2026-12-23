package p;
  class g #(type T=int);
    protected T m;
    int x;
    function void h2(int a); endfunction
    extern function void f();
  endclass
  function void g::f();
    x = m.h(1);
  endfunction
endpackage
module top; endmodule
