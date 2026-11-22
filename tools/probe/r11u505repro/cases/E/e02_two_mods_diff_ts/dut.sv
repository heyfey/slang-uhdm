`timescale 1ps/1fs
module top;
  parameter P = 5ns;
  child u();
endmodule
`timescale 10ns/1ns
module child;
  parameter Q = 5ns;
endmodule
