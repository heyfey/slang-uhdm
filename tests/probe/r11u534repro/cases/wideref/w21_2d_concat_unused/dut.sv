package p;
  parameter int LfsrWidth = 32;
  typedef logic [LfsrWidth-1:0][$clog2(LfsrWidth)-1:0] perm_t;
  parameter perm_t D = {
    160'h1e35ecba467fd1b12e958152c04fa43878a8daed
  };
endpackage
module top import p::*; #(parameter perm_t P = D) (output logic o);
  assign o = 1'b0;
endmodule
