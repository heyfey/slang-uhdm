package p;
  class ph;
    typedef bit edges_t[4];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x[i] = 0;
  endfunction
endpackage
module top;
endmodule
