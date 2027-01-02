module top(input [7:0] a, input [7:0] b, output [7:0] o);
  assign o = f(a, b);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      for (int k = 0; k < 8; k++)
        f[k] = x[k] & y[k];
    end
  endfunction
endmodule
