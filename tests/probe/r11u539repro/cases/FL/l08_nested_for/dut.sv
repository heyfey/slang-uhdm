// nested for loops accumulating into the return variable
module dut (output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer i, j;
    begin
      f = 0;
      for (i = 0; i < 3; i = i + 1)
        for (j = 0; j < 2; j = j + 1) f = f + 1;
    end
  endfunction
  assign y = f(4'd0);
endmodule
