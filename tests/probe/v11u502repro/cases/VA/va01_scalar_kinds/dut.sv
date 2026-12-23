// v11u502 VA: a paren-less function with scalar locals of every kind (name span).
module top(input [7:0] a, output [7:0] y);
  function [7:0] f;
    int i;
    logic [7:0] p;
    bit signed [3:0] s;
    string str;
    real r;
    event e;
    begin
      p = a; i = p; s = 1; r = 1.0; str = "x";
      f = p + i[7:0] + s;
    end
  endfunction
  assign y = f();
endmodule
