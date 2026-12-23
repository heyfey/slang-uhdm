package p;
  parameter int W = 8;
  class c;
    extern task t(int a = W);
  endclass
  task c::t(int a = W);
  endtask
endpackage
module top;
  import p::*;
endmodule
