module sub #(parameter int W = 4);
  typedef enum logic [W-1:0] {A0, A1, A2} k_t;
  k_t v[2] = '{A2, A1};
endmodule
module top;
  sub #(4) a();
  sub #(8) b();
endmodule
