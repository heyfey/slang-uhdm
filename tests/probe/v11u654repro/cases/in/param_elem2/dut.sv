module sub #(parameter int W = 4);
  typedef enum {A0, A1, A2} k_t;
  logic [W-1:0] v[2] = '{A2, A1};
endmodule
module top;
  sub #(4) a();
  sub #(16) b();
endmodule
