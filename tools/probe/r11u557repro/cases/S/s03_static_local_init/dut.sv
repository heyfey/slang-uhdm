// § requireConstantEval557: a static local WITH an initializer (slang skips
// it in a constant function; what Surelog does is recorded, not assumed)
module dut (output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k = 2;
    f = k + n;
  endfunction
  assign y = f(4'd1);
endmodule
