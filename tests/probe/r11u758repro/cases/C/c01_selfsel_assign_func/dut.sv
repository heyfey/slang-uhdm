package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    x[this] = 1;
    foreach (x[s]) x.delete(s);
  endfunction
endpackage
module top;
endmodule
