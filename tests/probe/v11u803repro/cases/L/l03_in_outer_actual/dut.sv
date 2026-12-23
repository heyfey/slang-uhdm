`define TG(Q, I) Q``.value[I]
`define NEG(X) ~(X)
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `NEG(`TG(rq, 1));
endmodule
