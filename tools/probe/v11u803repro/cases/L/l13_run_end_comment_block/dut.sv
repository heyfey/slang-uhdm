`define TG(Q) Q``.value[1]/* c */
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq) | 1'b0;
endmodule
