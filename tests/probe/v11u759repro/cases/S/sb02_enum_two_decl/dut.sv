package pk;
  enum {A, B} X, Y;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule
