package pk;
  class ph;
    bit m_pred[ph];
  endclass
  function int f(ph h);
    bit s[ph];
    int n;
    n = 0;
    s = h.m_pred;
    foreach (s[p]) foreach (p.m_pred[q]) n++;
    return n;
  endfunction
endpackage
module top;
endmodule
