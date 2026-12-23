package p;
  class c;
    int a[int][string];
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
