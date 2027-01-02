module top(input s, input n, input [7:0] i, output [7:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  wire [7:0] w = s ? i : f(n, i);
  assign o = w;
endmodule
