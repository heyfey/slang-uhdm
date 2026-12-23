package up;
  class ph;
    int m_cnt[int];
    extern function int sum();
  endclass
  function int ph::sum();
    int t = 0;
    foreach (m_cnt[i]) begin
      t += i;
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
