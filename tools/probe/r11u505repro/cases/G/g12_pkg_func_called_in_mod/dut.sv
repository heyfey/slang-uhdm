`timescale 1ps/1fs
package pk;
  parameter P = 5ns;
endpackage
module top;
  timeunit 10ps;
  parameter Q = pk::P + 5ns;
endmodule
