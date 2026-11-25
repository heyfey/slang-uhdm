// a sized hex literal as the value (control for the decimal law)
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    f = 8'h2a;
  endfunction
  assign y = f(4'd0);
endmodule
