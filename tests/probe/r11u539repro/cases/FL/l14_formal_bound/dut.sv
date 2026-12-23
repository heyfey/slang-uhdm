// the loop bound is the formal
module dut (output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0;
      for (k = 0; k < n; k = k + 1) f = f + 16'd2;
    end
  endfunction
  assign y = f(4'd3);
endmodule
