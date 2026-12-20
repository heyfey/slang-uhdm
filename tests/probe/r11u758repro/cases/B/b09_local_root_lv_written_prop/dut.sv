package p;
  class ph;
    typedef bit edges_t[ph];
    int m_q[$];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[p]) begin
      foreach (p.m_q[k]) m_q[k] = 1;
    end
  endfunction
endpackage
module top;
endmodule
