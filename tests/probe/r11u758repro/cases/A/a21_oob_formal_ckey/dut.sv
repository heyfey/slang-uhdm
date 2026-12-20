package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f(edges_t x);
  endclass
  function void ph::f(edges_t x);
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
