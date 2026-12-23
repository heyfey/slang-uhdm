package p;
  typedef logic [1:0] t;
endpackage
module ch #(parameter int N = 2)(output logic o);
  p::t [N-1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
module top(output logic [1:0] o);
  ch #(.N(2)) u0(.o(o[0]));
  ch #(.N(3)) u1(.o(o[1]));
endmodule
