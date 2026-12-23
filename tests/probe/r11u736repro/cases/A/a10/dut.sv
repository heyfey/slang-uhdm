package q2;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } impl_t;
  parameter bit [BW-1:0] B = 0;
  parameter bit [PW-1:0] P = 1;
  parameter impl_t IMPL = '{ sel: 2'd0, addr: {B, P} };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
