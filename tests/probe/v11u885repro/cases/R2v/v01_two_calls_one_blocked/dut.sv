module top(input s, input n, input [7:0] i, output [7:0] o, output [7:0] o2);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  assign o = 1'b0 ? i : f(n, i);
  assign o2 = f(n, i);
endmodule
