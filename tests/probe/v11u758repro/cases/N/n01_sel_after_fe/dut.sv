package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[k]) n++;
    x[this] = 1;
  endfunction
endpackage
module top;
endmodule
