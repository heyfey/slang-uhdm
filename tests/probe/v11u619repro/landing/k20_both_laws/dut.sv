package pk; localparam int unsigned W = $clog2(256); parameter logic [7:0] R = 8'(4'h3); endpackage
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic o);
  typedef logic [W-1:0] t_t;
  t_t x; assign x = a;
  always_comb begin case (x) R: o = 1; default: o = 0; endcase end
endmodule
