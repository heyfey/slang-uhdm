package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    edges_t y;
    x[this] = 1;
    foreach (y[k]) n++;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
