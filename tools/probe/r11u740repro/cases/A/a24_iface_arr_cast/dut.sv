package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } s_t;
endpackage
interface ifc import p::*; ();
  localparam s_t A [2] = '{'{e: e_t'('0), x: 4'd1}, '{e: N2, x: 4'd2}};
  s_t o;
  assign o = A[0];
endinterface
module dut (output p::s_t o);
  ifc u ();
  assign o = u.o;
endmodule
