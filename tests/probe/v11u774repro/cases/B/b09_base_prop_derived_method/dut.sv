package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
  endclass
  class dph extends ph;
    extern function void add(ph w);
  endclass
  function void dph::add(ph w);
    foreach (w.m_pred[p]) begin
      p.m_pred[this] = 1;
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::dph o;
  initial begin
    o = new;
    o.add(o);
    $display(ap::k);
  end
endmodule
