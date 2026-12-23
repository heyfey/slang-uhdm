package p;
  class ph;
    bit m_pred[ph];
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_pred[pred]) begin
      pred.m_pred[this] = 1;
    end
  endfunction
endpackage
module top; endmodule
