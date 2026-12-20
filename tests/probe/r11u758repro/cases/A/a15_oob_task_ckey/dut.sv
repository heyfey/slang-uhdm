package p;
  class ph;
    typedef bit edges_t[ph];
    extern task f();
  endclass
  task ph::f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endtask
endpackage
module top;
endmodule
