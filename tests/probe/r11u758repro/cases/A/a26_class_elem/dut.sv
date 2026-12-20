package p;
  class ph;
    typedef ph q_t[$];
    extern function void f();
  endclass
  function void ph::f();
    q_t x;
    foreach (x[i]) x[i] = null;
  endfunction
endpackage
module top;
  p::ph h; initial h = new;
endmodule
