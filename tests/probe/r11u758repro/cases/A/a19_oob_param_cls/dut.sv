package p;
  class ph #(int W = 1);
    typedef bit edges_t[string];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
  p::ph #(2) h; initial h = new;
endmodule
