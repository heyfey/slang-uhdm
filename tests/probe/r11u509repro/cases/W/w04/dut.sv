// r11u509 W/w04: size cast by a value parameter (pass 506 laws)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(width_p, reset_val_p = 0) (input clk_i, input reset_i, output reg [width_p-1:0] data_r);
  always @(posedge clk_i)
    if (reset_i) data_r <= width_p'(reset_val_p);
endmodule
module top; dut #(.width_p(3)) u(); endmodule
