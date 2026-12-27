module top (input logic [3:0] a [3], input logic [7:0] b, output logic [7:0] y);
  let w(x) = $bits(a)'(x);
  assign y = w(b);
endmodule
