module top (input logic [7:0] b, output logic [7:0] y);
  localparam int P = 8;
  let w(x) = P'(x);
  assign y = w(b);
endmodule
