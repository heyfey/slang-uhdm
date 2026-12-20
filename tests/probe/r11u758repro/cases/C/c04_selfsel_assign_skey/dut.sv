package p;
  class ph;
    typedef int edges_t[string];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    x["a"] = 1;
    foreach (x[s]) x.delete(s);
  endfunction
endpackage
module top;
endmodule
