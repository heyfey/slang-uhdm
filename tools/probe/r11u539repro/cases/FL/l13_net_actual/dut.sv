// a non-constant actual (a port) to the accumulating function
module dut (input [3:0] a, output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0;
      for (k = 0; k < 4; k = k + 1) f = f + 16'd3;
    end
  endfunction
  assign y = f(a);
endmodule
