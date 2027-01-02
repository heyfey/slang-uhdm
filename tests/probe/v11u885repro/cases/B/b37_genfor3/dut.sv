module top(input [7:0] a, input [7:0] b, output [23:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k*8 +: 8] = f(a, b);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      reg [7:0] t;
      t = 8'd5;
      f = t & x & y;
    end
  endfunction
  end
endmodule
