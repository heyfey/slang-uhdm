`timescale 1ps/1fs
module top;
  generate
    time v = 7ns;
    initial if ($time > 9ns) v = 11ns;
  endgenerate
endmodule
