package pkgx; parameter int WIDTH = 6; endpackage
module top import pkgx::*; (input logic [5:0] din, output logic [5:0] dout);
  typedef logic [WIDTH-1:0] word_t;
  word_t r;
  assign r = din; assign dout = r;
endmodule
