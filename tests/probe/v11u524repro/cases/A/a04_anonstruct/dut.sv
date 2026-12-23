module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q);
  inner #(struct packed { logic a; logic [2:0] b; }) u_in (.d(d), .q(q));
endmodule
