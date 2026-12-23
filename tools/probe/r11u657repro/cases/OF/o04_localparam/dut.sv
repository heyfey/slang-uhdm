package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
  parameter int PP = 1;
  typedef enum int { E0, E1 } e_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  localparam int L = 1;
  logic [$bits(pk::alias_t)-L:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
