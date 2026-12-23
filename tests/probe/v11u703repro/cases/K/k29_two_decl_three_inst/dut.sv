package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v, w;
  assign v.a = i;
  assign w.b = i;
  assign o = v.a ^ w.b;
endmodule
module dut (input logic i, output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gf
    lf #(.T(pk::s_t)) u (.i, .o(o[g]));
  end
endmodule
