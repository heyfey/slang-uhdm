module top(input [7:0] a, input [7:0] b, output [7:0] o);
  localparam [7:0] L = f(8'd1, 8'd3);
  assign o = L;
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
