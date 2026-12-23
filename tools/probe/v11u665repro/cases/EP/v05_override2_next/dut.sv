module ch #(parameter P = 5) (output logic [3:0] o, output logic [3:0] q);
  typedef enum logic [3:0] { C = P, D, E } e_t;
  assign o = C;
  assign q = E;
endmodule
module dut (output logic [3:0] o1, q1, o2, q2);
  ch #(.P(1)) u1 (.o(o1), .q(q1));
  ch #(.P(7)) u2 (.o(o2), .q(q2));
endmodule
