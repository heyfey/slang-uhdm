package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v, w;
  always_comb begin
    v.a = i;
    w.b = i;
  end
  assign o = v.a ^ w.b;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
