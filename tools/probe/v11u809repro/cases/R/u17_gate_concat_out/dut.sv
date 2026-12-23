module top(input a, input b, input [3:0] c, output o);
  wire w, w2;
  buf g({w}, w2, a);
endmodule
