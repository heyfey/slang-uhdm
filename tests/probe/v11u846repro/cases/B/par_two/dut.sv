module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x) = (x);
  assign y = w(b) + w(c);
endmodule
