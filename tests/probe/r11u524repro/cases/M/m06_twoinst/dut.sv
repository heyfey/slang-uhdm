module inner #(parameter type T = logic) (input logic [31:0] d, output logic [31:0] q);
  typedef struct packed { T a; logic v; } s_t;
  s_t r;
  assign r = d;
  assign q = r;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q1, output logic [31:0] q2);
  inner #(.T(logic [7:0])) i1 (.d(d), .q(q1));
  inner #(.T(logic [3:0])) i2 (.d(d), .q(q2));
endmodule
