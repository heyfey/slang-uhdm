`define TG(Q) Q``.value[1]
module top(output logic y);
  typedef struct packed { logic [3:0] value; } s_t;
  s_t [1:0] rq;
  assign rq = 8'h53;
  assign y = `TG(rq[1]);
endmodule
