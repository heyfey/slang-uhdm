package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  function automatic T fz(logic x);
    fz = {x, x};
  endfunction
  T v;
  assign v = fz(i);
  assign o = v.a;
endmodule
module dut (input logic i, output logic o);
  lf #(.T(pk::s_t)) u (.i, .o);
endmodule
