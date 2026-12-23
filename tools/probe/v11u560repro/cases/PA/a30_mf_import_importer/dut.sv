package p2;
  import p::*;
  int c;
endpackage
module top;
  initial begin p2::c = 1; p::v = 2; end
endmodule
