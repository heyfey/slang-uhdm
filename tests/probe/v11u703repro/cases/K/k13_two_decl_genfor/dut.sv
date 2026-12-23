package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gf
    T v, w;
    assign v.a = i;
    assign w.b = i;
  end
  assign o = gf[1].v.a ^ gf[2].w.b;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
