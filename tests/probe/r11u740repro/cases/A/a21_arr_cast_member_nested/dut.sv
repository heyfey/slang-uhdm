package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } i_t;
  typedef struct packed { i_t in; logic [3:0] y; } s_t;
  localparam s_t A [2] = '{'{in: '{e: e_t'('0), x: 4'd1}, y: 4'd3}, '{in: '{e: N2, x: 4'd2}, y: 4'd4}};
endpackage
module dut import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
