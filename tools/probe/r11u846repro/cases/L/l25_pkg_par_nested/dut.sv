package p;
  localparam int P = 8;
  let u(z) = P'(z);
  let w(x) = u(x);
endpackage
module top (input logic [7:0] b, output logic [7:0] y);
  assign y = p::w(b);
endmodule
