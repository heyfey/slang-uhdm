// r11u509 W/w05: size cast by a value parameter (pass 506 laws)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter int width_p = 4) (input clk_i, input reset_i, output reg [width_p-1:0] data_r);
  always @(posedge clk_i)
    if (reset_i) data_r <= width_p'(0);
endmodule
module top; endmodule
