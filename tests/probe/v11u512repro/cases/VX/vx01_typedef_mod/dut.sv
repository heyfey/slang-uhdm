module top();
  typedef enum logic [7:0] {A=8'h0, B={8{1'bz}}} t_t;
  t_t v = B;
endmodule
