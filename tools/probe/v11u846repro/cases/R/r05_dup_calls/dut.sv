module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = 4'(x);
  assign y = w(b) + w(b);
endmodule
