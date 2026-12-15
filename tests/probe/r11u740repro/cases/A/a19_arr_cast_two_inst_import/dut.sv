package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } s_t;
  localparam s_t A [2] = '{'{e: e_t'('0), x: 4'd1}, '{e: N2, x: 4'd2}};
endpackage
module c import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
module dut (input logic i, output p::s_t o1, output p::s_t o2, output p::s_t o3);
  c u1 (.i(i), .o(o1));
  c u2 (.i(i), .o(o2));
  c u3 (.i(i), .o(o3));
endmodule
