module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = b[3:0];
  assign y = w(b);
endmodule
