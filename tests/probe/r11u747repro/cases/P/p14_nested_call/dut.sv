`define TG(Q, I) Q``.value[I]
`define OUT(Q) `TG(Q, 1)
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `OUT(rq) & 1'b1;
endmodule
