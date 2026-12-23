`timescale 1ps/1fs
module top;
  case (1)
    1: begin : g
      localparam P = 5ns;
      time v = 7ns;
    end
  endcase
endmodule
