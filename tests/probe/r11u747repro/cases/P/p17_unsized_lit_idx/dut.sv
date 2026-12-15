`define TG(Q, I) Q``.value[I]
module top(output logic y, output logic z);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, 'd1) & 1'b1;
  assign z = `TG(rq, 2'b10) | 1'b0;
endmodule
