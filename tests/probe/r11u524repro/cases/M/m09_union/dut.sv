module inner #(parameter type T = logic) (input logic [7:0] d, output logic [7:0] q);
  typedef union packed { T a; logic [7:0] b; } u_t;
  u_t r;
  assign r.b = d;
  assign q = r.a;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  inner #(.T(logic [7:0])) i1 (.d(d), .q(q));
endmodule
