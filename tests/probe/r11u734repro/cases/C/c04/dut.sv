package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = {
    32'hac533bf4
  };
endpackage
module sub #(parameter logic [31:0] SP = '0) (output logic [31:0] o);
  assign o = SP;
endmodule
module top import p::*; #(parameter t P = D) (output logic [31:0] o);
  sub #(.SP(P)) u(.o(o));
endmodule
