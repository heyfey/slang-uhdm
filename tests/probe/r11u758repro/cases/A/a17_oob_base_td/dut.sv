package p;
  class b;
    typedef bit edges_t[string];
  endclass
  class ph extends b;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
