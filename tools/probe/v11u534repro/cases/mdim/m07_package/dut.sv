package p;
  parameter logic [31:0][4:0] A = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed};
  parameter logic [31:0][4:0] B = A;
endpackage
module top import p::*; (output logic o);
  assign o = B[0][0];
endmodule
