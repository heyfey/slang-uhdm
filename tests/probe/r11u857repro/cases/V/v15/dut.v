module top(input [3:0] a, output [3:0] z);
  function [3:0] f(input logic [3:0] x);
    f = ~x;
  endfunction
  assign z = f(a);
endmodule
