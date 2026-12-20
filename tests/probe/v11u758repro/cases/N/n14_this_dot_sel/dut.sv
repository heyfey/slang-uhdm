package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t x;
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    this.x[this] = 1;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
