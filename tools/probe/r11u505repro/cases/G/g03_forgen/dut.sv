`timescale 1ps/1fs
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam P = 5ns;
    time v = 7ns;
  end
endmodule
