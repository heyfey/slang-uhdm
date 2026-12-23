module m #(parameter type T = logic) (output logic o);
  T u;
  assign o = ^u;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  m #(.T(s_t)) b (o);
endmodule
