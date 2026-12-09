interface itf #(parameter int A = 16, parameter type T = logic) (); logic [A-1:0] a; T u; modport m (input a, input u); endinterface
module leaf #(parameter int A = 5) (itf.m p, output logic o); assign o = ^p.u; endmodule
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } s_t;
  itf #(.A(8), .T(s_t)) x (); leaf u (.p(x), .o(o));
endmodule
