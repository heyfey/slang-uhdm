package pk;
  typedef enum logic {EA, EB} s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v = T'(i);
  assign o = v[0];
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
