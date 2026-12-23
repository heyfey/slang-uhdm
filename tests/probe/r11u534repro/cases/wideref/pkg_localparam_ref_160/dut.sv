package p;
  parameter logic [159:0] D = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed;
endpackage
module top import p::*; (output logic [159:0] o);
  localparam logic [159:0] P = D;
  assign o = P;
endmodule
