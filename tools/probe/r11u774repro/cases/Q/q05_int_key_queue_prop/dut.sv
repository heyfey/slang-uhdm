package up;
  class ph;
    typedef int q_t[$];
    protected q_t m_q;
    extern function int sum();
  endclass
  function int ph::sum();
    int t = 0;
    foreach (m_q[i]) begin
      t += m_q[i];
    end
    return t;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.sum(), ap::k);
  end
endmodule
