package pk;
  enum {A, B} X, Y, Z;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule
