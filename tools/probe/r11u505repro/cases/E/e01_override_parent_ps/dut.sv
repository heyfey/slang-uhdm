`timescale 1ps/1fs
module top;
  child #(.P(5ns)) u();
endmodule
`timescale 1ns/1ns
module child #(parameter time P = 3ns);
  time q = P;
endmodule
