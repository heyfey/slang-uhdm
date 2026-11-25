// a compound accumulation in the loop body
module dut (output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 16'd0;
      for (k = 0; k < 5; k = k + 1) f += k;
    end
  endfunction
  assign y = f(4'd0);
endmodule
