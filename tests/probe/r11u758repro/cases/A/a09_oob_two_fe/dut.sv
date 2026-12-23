package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i); foreach (x[j]) x.delete(j);
  endfunction
endpackage
module top;
endmodule
