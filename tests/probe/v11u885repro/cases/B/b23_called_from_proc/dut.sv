module top(input [7:0] a, input [7:0] b, output [7:0] o);
  logic [7:0] r;
  always_comb r = f(a, b);
  assign o = r;
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      reg [7:0] t;
      t = 8'd5;
      f = t & x & y;
    end
  endfunction
endmodule
