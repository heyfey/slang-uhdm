package q2;
  parameter int BW = 1;
  parameter int PW = 3;
  parameter bit [0:0] B = 0;
  parameter bit [2:0] P = 1;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } impl_t;
  parameter impl_t IMPL = '{ sel: 2'd0, addr: {B, P} };
  parameter impl_t IMPLA [2] = '{ '{ sel: 2'd0, addr: {B, 3'd5} }, '{ sel: 2'd1, addr: {P, 1'b1} } };
endpackage
module m1 import q2::*; (output logic o);
  assign o = IMPL.addr[0] ^ IMPLA[1].addr[0];
endmodule
module m2 import q2::*; (output logic o);
  assign o = IMPL.sel[0];
endmodule
module top(output logic [5:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m1 u1(.o(o[k]));
  end
  m1 x(.o(o[3]));
  m2 y(.o(o[4]));
  m2 z(.o(o[5]));
endmodule
