package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void f(edges_t x);
  endclass
  function void ph::f(edges_t x);
    x[this] = 1;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
