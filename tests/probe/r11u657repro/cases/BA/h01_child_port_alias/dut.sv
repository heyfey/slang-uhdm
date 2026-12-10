package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module sub (input logic [$bits(pk::alias_t)-1:0] d_i, output logic [8:0] q_o);
  assign q_o = d_i;
endmodule
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  sub u (.d_i(d_i), .q_o(q_o));
endmodule
