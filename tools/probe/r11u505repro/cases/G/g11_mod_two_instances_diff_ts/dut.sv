`timescale 10ps/1ps
module top;
  child #(.P(5ns)) u1();
  child u2();
endmodule
`timescale 1ns/1ns
module child #(parameter time P = 3ns);
  localparam time Q = P + 2ns;
endmodule
