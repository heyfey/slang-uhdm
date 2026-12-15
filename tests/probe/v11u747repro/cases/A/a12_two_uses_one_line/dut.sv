`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] i, input logic [1:0] j, output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, i) & `TG(rq, j);
endmodule
