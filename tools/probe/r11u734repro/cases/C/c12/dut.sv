package p;
  parameter int W = 32;
  typedef logic [W-1:0][$clog2(W)-1:0] t;
  parameter t D = {32{5'h3}};
endpackage
module sub #(parameter logic [31:0][4:0] SP = '0) (output logic [159:0] o);
  assign o = SP;
endmodule
module top import p::*; #(parameter t P = D) (output logic [159:0] o);
  sub #(.SP(P)) u(.o(o));
endmodule
