module top();
  enum {A, B[2] = 10, C} v;
  initial v = B1;
  initial v = C;
endmodule
