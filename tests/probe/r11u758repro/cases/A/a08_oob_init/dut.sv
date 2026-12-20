package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x = m;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
