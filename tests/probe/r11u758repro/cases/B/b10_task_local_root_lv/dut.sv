package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
    extern task f();
  endclass
  task ph::f();
    edges_t y;
    foreach (y[s]) begin
      foreach (s.m_succ[t]) y[t] = 1;
    end
  endtask
endpackage
module top;
  p::ph h; initial h = new;
endmodule
