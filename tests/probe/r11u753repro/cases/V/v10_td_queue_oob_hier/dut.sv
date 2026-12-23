package p;
  class ph;
    typedef int q_t[$];
    q_t m_q;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_q[i]) begin
      m_q[i] = 1;
    end
  endfunction
endpackage
module top; endmodule
