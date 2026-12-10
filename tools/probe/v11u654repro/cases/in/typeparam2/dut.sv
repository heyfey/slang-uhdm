module sub #(parameter type T = logic [3:0]);
  typedef enum T {A0, A1, A2} k_t;
  k_t v[2] = '{A2, A1};
endmodule
module top;
  sub a();
  sub #(.T(byte)) b();
endmodule
