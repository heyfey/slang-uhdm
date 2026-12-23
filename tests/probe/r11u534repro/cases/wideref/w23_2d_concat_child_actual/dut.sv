package p;
  parameter int LfsrWidth = 32;
  typedef logic [LfsrWidth-1:0][$clog2(LfsrWidth)-1:0] perm_t;
  parameter perm_t D = {
    160'h1e35ecba467fd1b12e958152c04fa43878a8daed
  };
endpackage
module child #(parameter int W = 32, parameter logic [W-1:0][$clog2(W)-1:0] S = '0) (output logic [W*$clog2(W)-1:0] o);
  assign o = S;
endmodule
module top import p::*; #(parameter perm_t P = D) (output logic [159:0] o);
  child #(.W(32), .S(P)) u (.o(o));
endmodule
