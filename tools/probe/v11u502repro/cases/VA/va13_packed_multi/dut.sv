// v11u502 VA: multi-dimensional packed locals and a packed-and-unpacked local in a non-ANSI function.
module top(input [7:0] a, output [7:0] y);
  function [7:0] f;
    input [7:0] x;
    logic [1:0][3:0] pm;
    logic [1:0][3:0] pu [0:2];
    begin
      pm = x; pu[2] = pm;
      f = pu[2];
    end
  endfunction
  assign y = f(a);
endmodule
