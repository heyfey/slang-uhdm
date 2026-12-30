module m(input logic i, output logic o); assign o = i; endmodule
module top(output logic y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  m u(.i(K0[1]), .o(y));
endmodule
