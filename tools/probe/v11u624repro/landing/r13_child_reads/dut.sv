package kfg;
  typedef struct packed { logic [5:0] lo; int unsigned cnt; } d_t;
  parameter d_t DF = '{lo: 6'h2a, cnt: 7};
endpackage
module kid import kfg::*; (output logic [31:0] q);
  assign q = DF.cnt + 1;
endmodule
module top (output logic [31:0] q, output logic [31:0] q2);
  kid u1 (.q(q));
  kid u2 (.q(q2));
endmodule
