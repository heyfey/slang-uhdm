// v11u502 VS: a non-ANSI function with array and initialised locals in a module instantiated twice.
module sub(input [3:0] a, output [3:0] y);
  function [3:0] f;
    input [3:0] x;
    reg [3:0] t [0:1];
    reg [3:0] o = 4'd1;
    begin t[1] = x; f = t[1] + o; end
  endfunction
  assign y = f(a);
endmodule
module top(input [3:0] a, output [3:0] y0, output [3:0] y1);
  sub u0(.a(a), .y(y0));
  sub u1(.a(~a), .y(y1));
endmodule
