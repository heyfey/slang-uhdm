package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } s_t;
  localparam s_t A [2] = '{'{e: e_t'('1), x: 4'd1}, '{e: N2, x: 4'd2}};
endpackage
module dut import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
