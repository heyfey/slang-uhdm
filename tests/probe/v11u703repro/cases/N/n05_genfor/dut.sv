package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gf
    T loc;
    assign loc.a = i;
    assign loc.b = i;
  end
  assign o = gf[2].loc.a;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
