`timescale 1ps/1fs
module top;
  timeunit 100ps;
  module inner;
    parameter Q = 5ns;
  endmodule
  inner u();
  parameter P = 5ns;
endmodule
