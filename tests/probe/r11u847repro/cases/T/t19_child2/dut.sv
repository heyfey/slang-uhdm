package pk;
  typedef logic t_t;
endpackage

module sub (input pk::t_t d, output pk::t_t q);
  assign q = d;
endmodule

module top (input logic [1:0] d, output logic [1:0] q);
  sub u0 (.d(d[0]), .q(q[0]));
  sub u1 (.d(d[1]), .q(q[1]));
endmodule
