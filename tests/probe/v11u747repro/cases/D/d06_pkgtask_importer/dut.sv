package p;
  parameter int W = 8;
  task automatic pt(int a = W);
  endtask
endpackage
module top;
  import p::*;
endmodule
