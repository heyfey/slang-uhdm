package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
endpackage
module sub (input logic [8:0] d_i, output logic [$bits(pk::base_t)-'d1:0] q_o);
  assign q_o = d_i;
endmodule
module dut (input logic [8:0] d_i, output logic [8:0] q_o, output logic [8:0] r_o);
  sub u1 (.d_i(d_i), .q_o(q_o));
  sub u2 (.d_i(d_i), .q_o(r_o));
endmodule
