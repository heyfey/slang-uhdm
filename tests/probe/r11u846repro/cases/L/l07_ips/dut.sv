module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = x[1 +: 2];
  assign y = w(b);
endmodule
