module inner #(parameter type T = logic) (input logic [31:0] d, output logic [31:0] q);
  typedef struct packed { T a; logic v; } s_t;
  s_t r;
  assign r.a = d;
  assign r.v = 1'b1;
  assign q = r;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q);
  inner #(.T(logic [7:0])) i1 (.d(d), .q(q));
endmodule
