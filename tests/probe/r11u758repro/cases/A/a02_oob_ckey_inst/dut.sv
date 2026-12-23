package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top; p::ph h; initial h = new;
endmodule
