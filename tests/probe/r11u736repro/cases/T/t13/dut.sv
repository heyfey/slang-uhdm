package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [BW+PW-1:0] addr; } in_t;
  typedef struct packed { logic [1:0] sel; in_t i; } s_t;
  parameter s_t PA [2] = '{ '{ sel: 2'd0, i: 4'd1 }, '{ sel: 2'd1, i: 4'd2 } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
