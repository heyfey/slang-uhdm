package p;
  class c;
    extern task t();
  endclass
  task c::t();
    int v[c];
    v.delete();
  endtask
endpackage
module top;
  import p::*;
endmodule
