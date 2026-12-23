package p;
  class g #(type T=int);
    protected T m;
    int x;
    extern function void f();
  endclass
  function void g::f();
    $display(m.h(this));
  endfunction
endpackage
module top; endmodule
