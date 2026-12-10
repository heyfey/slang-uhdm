package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input pk::alias_t d_i, output logic [8:0] q_o);
  assign q_o = d_i;
endmodule
