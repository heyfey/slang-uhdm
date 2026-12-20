package p;
  class ph;
    typedef bit edges_t[string];
    extern function void f();
  endclass
  function void ph::f();
    static edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
