package p;
  class ph;
    typedef bit edges_t[ph];
    task f();
      edges_t x;
      foreach (x[i]) x.delete(i);
    endtask
  endclass
endpackage
module top;
endmodule
