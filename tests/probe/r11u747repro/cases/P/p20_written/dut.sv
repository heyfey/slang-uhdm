`define TG(Q) Q``.value
module top(output logic [3:0] y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = rq.value & 4'h1;
endmodule
