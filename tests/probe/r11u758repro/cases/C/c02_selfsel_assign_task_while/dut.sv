package p;
  class ph;
    typedef bit edges_t[ph];
    extern task f();
  endclass
  task ph::f();
    bit more = 1;
    edges_t x;
    x[this] = 1;
    while (more) begin
      more = 0;
      foreach (x[s]) begin
        s.f();
      end
    end
  endtask
endpackage
module top;
  p::ph h; initial h = new;
endmodule
