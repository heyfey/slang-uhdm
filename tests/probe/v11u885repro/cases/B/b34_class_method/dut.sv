module top(input [7:0] a, input [7:0] b, output [7:0] o);
  class C;
    function [7:0] f(input [7:0] x, input [7:0] y);
      begin : blk
        reg [7:0] t;
        t = 8'd5;
        f = t & x & y;
      end
    endfunction
  endclass
  assign o = a;
endmodule
