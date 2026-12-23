`define TG(Q, I) Q``.value[I]
module top(output logic y);
  struct packed { logic [3:0] value; } rq, rqqqq;
  assign rq = 4'h5;
  assign rqqqq = 4'h3;
  assign y = `TG(rq, 1) & `TG(rqqqq, 2);
endmodule
