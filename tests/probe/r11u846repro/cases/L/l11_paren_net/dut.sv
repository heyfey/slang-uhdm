module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = (b) + 1;
  assign y = w(b);
endmodule
