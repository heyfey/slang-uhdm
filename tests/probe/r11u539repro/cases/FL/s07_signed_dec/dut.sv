// a signed sized decimal literal
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    f = 8'sd3;
  endfunction
  assign y = f(4'd0);
endmodule
