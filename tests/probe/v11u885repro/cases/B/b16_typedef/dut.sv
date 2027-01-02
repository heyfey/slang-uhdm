typedef logic [7:0] byte_t;
module top(input [7:0] a, input [7:0] b, output [7:0] o);
  assign o = f(a, b);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      byte_t t;
      t = 8'd5;
      f = t & x & y;
    end
  endfunction
endmodule
