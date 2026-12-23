`define TG(Q=rq, I=1) Q``.value[I]
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG();
endmodule
