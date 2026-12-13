package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module dut (input logic i, output logic o);
  if (1) begin : gb
    lf #(.T(pk::s_t)) u (.i, .o);
  end
endmodule
