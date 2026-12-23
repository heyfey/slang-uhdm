package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x; bit b;
    b = x[this];
  endfunction
endpackage
module top;
endmodule
