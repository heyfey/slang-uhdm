`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] i, output logic y, output logic z);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, i) & 1'b1;
`undef TG
`define TG(Q, I) Q.value[I]
  assign z = `TG(rq, i) & 1'b1;
endmodule
