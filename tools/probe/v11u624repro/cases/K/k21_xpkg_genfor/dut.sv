package rp;
  parameter int M = 4;
endpackage
package cfg;
  localparam int unsigned N = rp::M;
  typedef enum logic [2:0] {IA, IB} m_e;
  typedef struct packed { logic [N-1:0][15:0] acc; m_e [N-1:0] st; } c_t;
  parameter c_t CF = '{acc: '0, st: {N{IA}}};
endpackage
module kid import cfg::*; (output logic [3:0] q);
  assign q = {CF.st[1:0], CF.acc[0][1:0]} ^ 4'h5;
endmodule
module top(output logic [3:0] q [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    kid u(.q(q[k]));
  end
endmodule
