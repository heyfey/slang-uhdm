package p;
  class ph;
    typedef bit e_t[ph];
    extern task t();
  endclass
  task ph::t();
    e_t loc;
    foreach (loc[k]) k.t();
  endtask
endpackage
module top; endmodule
