module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef union packed { T a; T b; } u_t;
  u_t r;
  assign r.a = d;
  assign q = r.b;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(logic [5:0]) u_in (.d(d), .q(q));
endmodule
