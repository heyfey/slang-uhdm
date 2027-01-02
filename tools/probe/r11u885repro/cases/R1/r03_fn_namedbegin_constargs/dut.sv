module top(input [7:0] a, input [7:0] b, output [7:0] o);
  assign o = f(8'h1, 8'h2);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      integer i;
      for (i = 0; i <= 7; i = i + 1)
        f[i] = x[i] & y[i];
    end
  endfunction
endmodule
