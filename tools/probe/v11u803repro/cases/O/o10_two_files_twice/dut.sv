`include "inc.svh"
module top(output logic y, output logic z);
  struct packed { logic [3:0] value; } rq, longer_rq;
  assign rq = 4'h5;
  assign longer_rq = 4'ha;
  assign y = `TG(rq, 1);
  assign z = `TG(longer_rq, 3) ^ `TG(rq, 0);
endmodule
