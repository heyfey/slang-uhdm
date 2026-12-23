package up;
  class C;
    typedef bit edges_t[C];
    typedef int iq_t[$];
    typedef byte m2_t[2][string];
    edges_t m_p;
    iq_t m_q;
    m2_t m_2;
    C nxt;
    extern function int add(C w);
    extern task run(input C w, output int n);
    function int cnt(C w);
      int n;
      foreach (w.m_q[i]) n += w.m_q[i];
      return n;
    endfunction
  endclass
  function int C::add(C w);
    int n;
    C h;
    h = w;
    foreach (w.m_p[q]) n++;
    foreach (this.m_p[q]) n++;
    foreach (w.nxt.m_q[i]) n += i;
    foreach (h.m_2[i, s]) n += h.m_2[i][s];
    return n;
  endfunction
  task C::run(input C w, output int n);
    n = 0;
    foreach (w.m_q[k]) n += w.m_q[k];
  endtask
endpackage
package b;
  import up::*;
endpackage
import up::*;
module top;
  import b::*;
  C c;
endmodule
