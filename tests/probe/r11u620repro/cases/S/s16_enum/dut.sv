package p; typedef enum logic [1:0] {A, B} e_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  T r;
  assign r = T'(0);
  assign o = ^r;
endmodule
module top (output logic o);
  sub #(.T(p::e_t)) u (.o(o));
endmodule
