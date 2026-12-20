package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[p]) begin
      foreach (p.m_pred[q]) m_pred[q] = 1;
    end
  endfunction
endpackage
module top; p::ph h; initial h = new;
endmodule
