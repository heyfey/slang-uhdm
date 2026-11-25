// control: a non-constant actual to a while-loop accumulator
module dut (input [3:0] a, output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0; k = 0;
      while (k < 4) begin f = f + 16'd3; k = k + 1; end
    end
  endfunction
  assign y = f(a);
endmodule
