package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    protected ph m_end;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    m_end = w;
    foreach (m_end.m_succ[s]) begin
      m_end = s;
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
    o.add(o);
    $display(ap::k);
  end
endmodule
