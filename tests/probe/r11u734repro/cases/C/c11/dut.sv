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
module top import p::*; #(parameter t P = D) (output logic [479:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub #(.SP(P)) u(.o(o[i*160 +: 160]));
  end
endmodule
