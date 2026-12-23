package p; typedef enum logic [1:0] {A, B} e_t; endpackage
module sub #(parameter type T = logic) (input logic i, output logic o);
  T r;
  always_comb r = i ? p::A : p::B;
  assign o = ^r;
endmodule
module top (input logic i, output logic o);
  sub #(.T(p::e_t)) u (.i(i), .o(o));
endmodule
