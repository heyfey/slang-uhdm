package pk;
  parameter int W = 32;
  parameter logic [159:0] D = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed;
endpackage
module c import pk::*; #(
  parameter logic [159:0] P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module m import pk::*; #(
  parameter logic [159:0] R = D
) (output logic o);
  c #(.P(R)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter logic [159:0] Q = D
) (output logic o);
  m #(.R(Q)) um(.o(o));
endmodule
