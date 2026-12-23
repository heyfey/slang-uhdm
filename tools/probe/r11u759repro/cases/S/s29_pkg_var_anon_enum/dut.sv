package p;
  enum {A, B} X, Y;
  bit found;
endpackage
module top;
  initial p::found = 1'b1;
endmodule
