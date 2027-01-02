module top(input n, input [7:0] i, output [15:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  function [7:0] g;
    input M;
    input [7:0] E;
    g = M ? E : 8'h0;
  endfunction
  assign o = {i, f(n, g(n, i))};
endmodule
