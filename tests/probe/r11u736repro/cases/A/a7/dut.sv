package q2;
  parameter int BW = 1;
  parameter bit [BW-1:0] B = 0;
  parameter bit [2:0] P = 1;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } impl_t;
  parameter impl_t IMPL = '{ sel: 2'd0, addr: {B, P} };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
