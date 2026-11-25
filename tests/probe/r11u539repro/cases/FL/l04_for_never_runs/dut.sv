// the loop condition is false on entry: the pre-loop literal is the value
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    integer k;
    begin
      f = 8'd5;
      for (k = 0; k < 0; k = k + 1) f = f + 8'd1;
    end
  endfunction
  assign y = f(4'd0);
endmodule
