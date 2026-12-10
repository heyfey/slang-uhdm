package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  typedef struct packed { logic [$bits(pk::alias_t)-1:0] f; } s_t;
  s_t v;
  assign v = d_i;
  assign q_o = v;
endmodule
