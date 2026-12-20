package p;
  class ph;
    typedef bit edges_t[ph];
    typedef int s_t[string];
    s_t m_s;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[p]) begin
      foreach (p.m_s[k]) m_s[k] = 1;
    end
  endfunction
endpackage
module top;
endmodule
