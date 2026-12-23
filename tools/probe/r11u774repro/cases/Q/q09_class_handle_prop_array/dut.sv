package up;
  class ph;
    typedef ph q_t[$];
    protected q_t m_q;
    protected ph m_end;
    extern function void add();
  endclass
  function void ph::add();
    foreach (m_q[i]) begin
      m_end = m_q[i];
    end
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
    o.add();
    $display(ap::k);
  end
endmodule
