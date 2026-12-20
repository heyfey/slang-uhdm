package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void get_preds(ref edges_t preds);
  endclass
  function void ph::get_preds(ref edges_t preds);
    foreach (m_pred[p]) preds[p] = 1;
  endfunction
endpackage
module top; endmodule
