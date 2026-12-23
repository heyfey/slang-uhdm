package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_pred;
    extern function void get_preds(output edges_t pos);
    protected edges_t m_out;
    function void run();
      get_preds(m_out);
    endfunction
  endclass
  function void ph::get_preds(output edges_t pos);
    ph succ[];
    succ = new[1];
    succ[0] = this;
    foreach (succ[s]) begin
      foreach (succ[s].m_pred[pred]) begin
        pos[pred] = 1;
      end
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
    o.run();
    $display(ap::k);
  end
endmodule
