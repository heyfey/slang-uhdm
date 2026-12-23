package p;
  typedef bit edges_t[string];
  class ph;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
