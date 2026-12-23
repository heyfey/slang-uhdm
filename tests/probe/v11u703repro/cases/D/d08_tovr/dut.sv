package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module dm #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] d, output logic o);
  dm #(.N(2), .T(pk::s_t)) u (.p(d), .o);
endmodule
