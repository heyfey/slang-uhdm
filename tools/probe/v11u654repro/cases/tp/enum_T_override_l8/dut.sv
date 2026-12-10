module sub #(parameter type T = logic [5:0]);
  typedef enum T {A0, A1, A2} k_t;
  logic [7:0] v[2] = '{A2, A1};
endmodule
module top;
  sub a();
  sub #(.T(logic [2:0])) b();
endmodule
