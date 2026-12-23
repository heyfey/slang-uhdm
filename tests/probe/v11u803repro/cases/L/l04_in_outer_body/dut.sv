`define TG(Q, I) Q``.value[I]
`define MID(Q) (`TG(Q, 2) | 1'b0)
`define TOP3(Q) ~`MID(Q)
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TOP3(rq);
endmodule
