package p;
  class ph;
    typedef int q_t[$];
    extern task f();
  endclass
  task ph::f();
    begin
      q_t x;
      foreach (x[i]) x[i] = i;
    end
  endtask
endpackage
module top;
  p::ph h; initial h = new;
endmodule
