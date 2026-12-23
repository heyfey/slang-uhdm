package up;
  class ph;
    int m_cnt[ph];
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_cnt[p]) begin
      p.m_cnt[this] = 1;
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
