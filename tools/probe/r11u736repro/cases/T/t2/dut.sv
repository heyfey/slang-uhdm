package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } s_t;
  parameter s_t PA [2] = '{ '{ sel: 2'd0, addr: 4'd1 }, '{ sel: 2'd1, addr: 4'd2 } };
endpackage
module m import p::*; (output logic o);
  assign o = PA[0][0];
endmodule
module top(output logic o);
  m u(.o(o));
endmodule
