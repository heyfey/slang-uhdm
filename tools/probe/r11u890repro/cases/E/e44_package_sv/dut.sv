package p;
  parameter P = 1;
endpackage
module top(output b);
  import p::*;
  assign b = P;
endmodule
