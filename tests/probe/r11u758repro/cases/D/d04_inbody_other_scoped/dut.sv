package p;
  class o;
    typedef bit edges_t[string];
  endclass
  class h;
    task f();
      o::edges_t x;
      foreach (x[i]) x.delete(i);
    endtask
  endclass
endpackage
module top;
endmodule
