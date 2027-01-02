module m #(parameter P = 1) (input n, input [7:0] i, output [15:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  assign o = {i, f(n, i)};
endmodule
module top(input n, input [7:0] i, output [15:0] o, output [15:0] o2);
  m #(1) u1(n, i, o);
  m #(2) u2(n, i, o2);
endmodule
