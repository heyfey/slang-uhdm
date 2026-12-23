`define TG(Q) Q``.value[1][0]
module top(output logic y);
  struct packed { logic [1:0][3:0] value; } rq;
  assign rq = 8'h53;
  assign y = `TG(rq);
endmodule
