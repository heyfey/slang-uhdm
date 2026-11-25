package pk; typedef struct packed { logic [2:0] a; logic b; } s_t; endpackage
module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut import pk::*; (input s_t d, output s_t q, output logic [7:0] w);
  inner #(s_t) i1 (.d(d), .q(q), .w(w));
endmodule
