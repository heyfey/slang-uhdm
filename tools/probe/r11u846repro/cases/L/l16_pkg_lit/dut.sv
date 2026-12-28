package p;
  let w(x) = 8'(x);
endpackage
module top (input logic [7:0] b, output logic [7:0] y);
  assign y = p::w(b);
endmodule
