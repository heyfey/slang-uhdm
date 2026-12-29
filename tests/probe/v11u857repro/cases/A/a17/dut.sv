module top(c, y);
  input c;
  output [3:0] y;
  function [3:0] f;
    input [3:0] x;
    reg signed [3:0] x;
    f = x;
  endfunction
  assign y = f(4'd3);
endmodule
