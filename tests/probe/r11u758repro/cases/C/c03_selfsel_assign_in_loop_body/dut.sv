package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[s]) x[s] = 0;
  endfunction
endpackage
module top;
endmodule
