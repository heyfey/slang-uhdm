package pk;
  localparam int P = 8;
  let w(x) = P'(x);
endpackage
module top (input logic [7:0] b, output logic [7:0] y);
  import pk::*;
  assign y = w(b);
endmodule
