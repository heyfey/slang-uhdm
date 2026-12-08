package cfg;
  localparam int N = 6;
  typedef enum logic [1:0] {IA, IB, IC} m_e;
  typedef struct packed { logic [5:0] lo; logic [N-1:0] hi; int unsigned cnt; m_e md; } c_t;
  parameter c_t CF = '{lo: 6'h2a, hi: 6'h15, cnt: 7, md: IB};
endpackage
module kid import cfg::*; (output logic [2:0] q);
  assign q = CF.lo[2:0];
endmodule
module top(output logic [2:0] q, output logic [2:0] r);
  kid u(.q(q));
  kid v(.q(r));
endmodule
