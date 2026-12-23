package p;
  parameter int W = 32;
  typedef logic [W-1:0][$clog2(W)-1:0] t;
  parameter t D = {
    160'h1e35ecba467fd1b12e958152c04fa43878a8daed
  };
endpackage
module sub #(parameter logic [31:0][4:0] SP = '0) (output logic [159:0] o);
  assign o = SP;
endmodule
module top import p::*; #(parameter t P = D) (output logic [159:0] o1, output logic [159:0] o2, output logic [159:0] o3);
  sub #(.SP(P)) u1(.o(o1));
  sub #(.SP(P)) u2(.o(o2));
  if (1) begin : g
    sub #(.SP(P)) u3(.o(o3));
  end
endmodule
