package pk;
  typedef union packed { logic [1:0] w; logic [1:0] x; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.w = {i, i};
  assign o = v.w[0];
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
