package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    int n;
    extern function void f();
  endclass
  function void ph::f();
    foreach (m_pred[p]) n++;
    begin
      edges_t m_pred;
      foreach (m_pred[p]) n++;
    end
  endfunction
endpackage
module top;
  pk::ph h; initial h = new;
endmodule
