`define TG(Q, I) Q``.value[I]
module top(output logic y, output logic z);
  struct packed { logic [3:0] value; } rq, rqqqq;
  assign rq = 4'h5;
  assign rqqqq = 4'h3;
  assign y = `TG(rqqqq, 1);
  assign z = `TG(rq, 3);
endmodule
