module top(a, y);
  input signed [3:0] a;
  wire [3:0] a;
  output [3:0] y;
  function [3:0] f;
    input [3:0] x;
    f = x;
  endfunction
  assign y = f(a);
endmodule
