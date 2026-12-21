package pk;
  typedef logic [159:0] t_t;
  parameter logic [159:0] D = {40'h1, 40'h2, 40'h3, 40'h4};
endpackage
module c import pk::*; #(
  parameter logic [159:0] P = D
) (output logic o);
  assign o = ^P;
endmodule
module m1 import pk::*; #(
  parameter logic [159:0] R1 = D
) (output logic o);
  c #(.P(R1)) u(.o(o));
endmodule
module top import pk::*; (output logic o);
  m1 #(.R1({40'h5, 40'h6, 40'h7, 40'h8})) u(.o(o));
endmodule
