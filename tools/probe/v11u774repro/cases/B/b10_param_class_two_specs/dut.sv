package up;
  class ph #(int W = 1);
    typedef bit edges_t[ph#(W)];
    edges_t m_pred;
    extern function void add(ph#(W) w);
  endclass
  function void ph::add(ph#(W) w);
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
  up::ph #(1) o;
  up::ph #(2) o2;
  initial begin
    o = new;
    o2 = new;
    o.add(o);
    o2.add(o2);
    $display(ap::k);
  end
endmodule
