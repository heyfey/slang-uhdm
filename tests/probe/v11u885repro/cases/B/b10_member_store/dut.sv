typedef struct packed {logic [7:0] a;} s_t;
module top(input [7:0] a, input [7:0] b, output [7:0] o);
  assign o = f(a, b);
  function [7:0] f;
    input [7:0] x;
    input [7:0] y;
    begin : blk
      s_t t;
      t.a = 8'd5;
      f = t.a & x & y;
    end
  endfunction
endmodule
