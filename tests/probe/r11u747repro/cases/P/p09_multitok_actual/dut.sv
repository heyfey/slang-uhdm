`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] i, output logic y);
  struct packed { struct packed { logic [3:0] value; } rq; } s;
  assign s = 4'h5;
  assign y = `TG(s.rq, i) & 1'b1;
endmodule
