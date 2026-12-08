package kfg;
  typedef enum logic [1:0] {JA, JB, JC} j_e;
  typedef struct packed { logic [5:0] lo; logic [5:0] hi; int unsigned cnt; j_e md; } d_t;
  parameter d_t DF = '{lo: 6'h2a, hi: 6'h15, cnt: 7, md: JB};
endpackage
module top import kfg::*; (input logic [31:0] s, output logic [31:0] q);
  assign q = DF.cnt > 3 ? 32'd1 : 32'd2;
endmodule
