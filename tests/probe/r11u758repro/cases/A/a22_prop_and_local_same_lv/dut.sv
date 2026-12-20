package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (m_pred[p]) x[p] = 1;
    foreach (x[p]) x.delete(p);
  endfunction
endpackage
module top;
  p::ph h; initial h = new;
endmodule
