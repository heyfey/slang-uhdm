package p;
  class o;
    typedef bit edges_t[string];
  endclass
  class ph;
    extern function void f();
  endclass
  function void ph::f();
    o::edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
