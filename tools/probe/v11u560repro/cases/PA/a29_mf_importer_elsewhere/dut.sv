package p2;
  import p::*;
  int c;
endpackage
import p2::*;
module top;
  initial begin c = 1; p::v = 2; end
endmodule
