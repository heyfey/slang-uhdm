package cfg;
  localparam int N = 6;
  typedef enum logic [1:0] {IA, IB, IC} m_e;
  typedef struct packed { logic [5:0] lo; logic [N-1:0] hi; int unsigned cnt; m_e md; } c_t;
  parameter c_t CF = '{lo: 6'h2a, hi: 6'h15, cnt: 7, md: IB};
endpackage
module top import cfg::*; (input logic [31:0] s, output logic [31:0] q);
  assign q = CF.cnt + s;
endmodule
