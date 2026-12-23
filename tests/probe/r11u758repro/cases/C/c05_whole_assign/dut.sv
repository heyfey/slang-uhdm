package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    x = m;
    foreach (x[s]) x.delete(s);
  endfunction
endpackage
module top;
endmodule
