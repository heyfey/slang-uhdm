module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef struct packed { struct packed { T x; logic y; } in; logic b; } o_t;
  o_t r;
  assign r.in.x = d;
  assign r.in.y = 1'b0;
  assign r.b = 1'b1;
  assign q = r.in.x;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
