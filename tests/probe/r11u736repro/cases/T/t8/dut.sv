package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } s_t;
  parameter s_t PS = '{ sel: 2'd1, addr: 4'd3 };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
