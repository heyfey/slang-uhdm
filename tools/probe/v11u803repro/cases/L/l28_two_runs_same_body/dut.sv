`define TG2(Q, R) Q``.value[1] & R``.value[2]
module top(output logic y);
  struct packed { logic [3:0] value; } rq, rqqq;
  assign rq = 4'h5;
  assign rqqq = 4'h6;
  assign y = `TG2(rqqq, rq);
endmodule
