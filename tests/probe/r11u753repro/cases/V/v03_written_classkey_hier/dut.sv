package p;
  class ph;
    bit m_pred[ph];
    function void add(ph w);
      foreach (w.m_pred[pred]) begin
        pred.m_pred[this] = 1;
      end
    endfunction
  endclass
endpackage
module top; endmodule
