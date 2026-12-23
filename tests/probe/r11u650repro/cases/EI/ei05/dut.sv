package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module dut (output logic [2:0] o);
  import p::*;
  typedef struct packed { logic x; e_t m; } s_t;
  localparam s_t D = '{x: 1'b1, m: A};
  assign o = D;
endmodule
