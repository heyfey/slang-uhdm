package pk;
  enum {A, B} X;
endpackage
module top;
  import pk::*;
  initial X = B;
endmodule
