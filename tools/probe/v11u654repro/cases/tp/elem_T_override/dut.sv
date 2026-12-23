module sub #(parameter type T = logic [7:0]);
  typedef enum logic [3:0] {A0, A1, A2} k_t;
  T v[2] = '{A2, A1};
endmodule
module top;
  sub a();
  sub #(.T(shortint)) b();
endmodule
