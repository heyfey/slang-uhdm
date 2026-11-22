module dut #(width_p, reset_val_p = 0) (input clk_i, input reset_i, output reg [width_p-1:0] data_r);
  always @(posedge clk_i)
    if (reset_i) data_r <= width_p'(reset_val_p);
endmodule
module top; endmodule
