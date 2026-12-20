package pk;
  class ph;
    typedef int edges_t[ph];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    x[this] += 1;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
