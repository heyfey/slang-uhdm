module top(input [7:0] a, input [7:0] b, output [7:0] o);
  assign o = f(a, b);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      integer i;
      f = 8'd1;
      for (i = 0; i < 2; i = i + 1)
        f = f + 8'd1;
      f = 8'd9;
    end
  endfunction
endmodule
