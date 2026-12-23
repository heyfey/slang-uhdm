package pk;
  typedef enum logic [2:0] { NoKey, SecretManufKey } key_sel_e;
  typedef logic [2:0] t3;
  typedef struct packed { logic [3:0] a; logic [3:0] k; logic b; } s_t;
  localparam s_t S = '{ a: 4'd1, k: key_sel_e'(SecretManufKey), b: 1'b0 };
endpackage
module dut import pk::*; (output logic [8:0] o);
  assign o = S;
endmodule
