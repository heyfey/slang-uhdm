package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
  parameter int PP = 1;
  typedef enum int { E0, E1 } e_t;
endpackage
module dut (input logic [$bits(pk::alias_t)-pk::E1:0] d_i, output logic [8:0] q_o);
  assign q_o = d_i;
endmodule
