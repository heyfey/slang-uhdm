package pk;
  enum bit [1:0] {A, B} X, Y;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule
